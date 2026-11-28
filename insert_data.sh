#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

declare -A teams
team_values=""
game_values=""

sql_quote() {
  local value=$1
  value=${value//\'/\'\'}
  printf "'%s'" "$value"
}

while IFS=, read -r year round winner opponent winner_goals opponent_goals
do
  if [[ $year == "year" ]]
  then
    continue
  fi

  teams["$winner"]=1
  teams["$opponent"]=1

  winner_sql=$(sql_quote "$winner")
  opponent_sql=$(sql_quote "$opponent")
  round_sql=$(sql_quote "$round")

  if [[ -n $game_values ]]
  then
    game_values+=","
  fi
  game_values+="($year, $round_sql, $winner_sql, $opponent_sql, $winner_goals, $opponent_goals)"
done < games.csv

for team in "${!teams[@]}"
do
  if [[ -n $team_values ]]
  then
    team_values+=","
  fi
  team_values+="($(sql_quote "$team"))"
done

$PSQL "INSERT INTO teams(name) VALUES $team_values ON CONFLICT (name) DO NOTHING;
WITH game_data(year, round, winner, opponent, winner_goals, opponent_goals) AS (
  VALUES $game_values
)
INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals)
SELECT gd.year, gd.round, winner.team_id, opponent.team_id, gd.winner_goals, gd.opponent_goals
FROM game_data gd
JOIN teams winner ON winner.name = gd.winner
JOIN teams opponent ON opponent.name = gd.opponent
WHERE NOT EXISTS (
  SELECT 1
  FROM games existing
  WHERE existing.year = gd.year
    AND existing.round = gd.round
    AND existing.winner_id = winner.team_id
    AND existing.opponent_id = opponent.team_id
    AND existing.winner_goals = gd.winner_goals
    AND existing.opponent_goals = gd.opponent_goals
);"

-- Soccer Stats API schema
-- Order matters: create tables before anything that references them.

DROP TABLE IF EXISTS appearances, games, players, clubs, competitions;

CREATE TABLE competitions (
    competition_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    sub_type TEXT NOT NULL,
    type TEXT NOT NULL,
    country_name TEXT,
    confederation TEXT NOT NULL,
    total_clubs INTEGER
);

CREATE TABLE clubs (
    club_id                 INTEGER PRIMARY KEY,
    name                    TEXT NOT NULL,
    domestic_competition_id TEXT NOT NULL REFERENCES competitions(competition_id),
    squad_size              INTEGER NOT NULL,
    average_age             NUMERIC,
    foreigners_number       INTEGER NOT NULL,
    foreigners_percentage   NUMERIC,
    national_team_players   INTEGER NOT NULL,
    stadium_name            TEXT NOT NULL,
    stadium_seats           INTEGER NOT NULL,
    coach_name              TEXT,
    last_season             INTEGER NOT NULL
);

CREATE TABLE players (
    player_id                   INTEGER PRIMARY KEY,
    name                        TEXT NOT NULL,
    current_club_id             INTEGER NOT NULL REFERENCES clubs(club_id),
    last_season                 INTEGER NOT NULL,
    position                    TEXT NOT NULL,
    sub_position                TEXT,
    foot                        TEXT,
    height_in_cm                INTEGER,
    date_of_birth               DATE,
    country_of_birth            TEXT,
    city_of_birth               TEXT,
    country_of_citizenship      TEXT,
    contract_expiration_date    DATE,
    agent_name                  TEXT,
    international_caps          INTEGER,
    international_goals         INTEGER,
    market_value_in_eur         INTEGER,
    highest_market_value_in_eur INTEGER
);

CREATE TABLE games (
    game_id                 INTEGER PRIMARY KEY,
    competition_id          TEXT NOT NULL REFERENCES competitions(competition_id),
    season                  INTEGER NOT NULL,
    round                   TEXT NOT NULL,
    date                    DATE NOT NULL,
    home_club_id            INTEGER NOT NULL REFERENCES clubs(club_id),
    away_club_id            INTEGER NOT NULL REFERENCES clubs(club_id),
    home_club_goals         INTEGER NOT NULL,
    away_club_goals         INTEGER NOT NULL,
    home_club_position      INTEGER,
    away_club_position      INTEGER,
    home_club_manager_name  TEXT,
    away_club_manager_name  TEXT,
    stadium                 TEXT,
    attendance              INTEGER,
    referee                 TEXT
);

CREATE TABLE appearances (
    appearance_id   TEXT PRIMARY KEY,
    game_id         INTEGER NOT NULL REFERENCES games(game_id),
    player_id       INTEGER NOT NULL REFERENCES players(player_id),
    player_club_id  INTEGER NOT NULL REFERENCES clubs(club_id),
    yellow_cards    INTEGER NOT NULL,
    red_cards       INTEGER NOT NULL,
    goals           INTEGER NOT NULL,
    assists         INTEGER NOT NULL,
    minutes_played  INTEGER NOT NULL
);
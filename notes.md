
# Connections
- clubs.domestic_competition_id → competitions.competition_id  (one competition, many clubs)
- players.current_club_id → clubs.club_id  (one club, many players)
- games.competition_id → competitions.competition_id  (one competition, many games)
- games.home_club_id   → clubs.club_id  (one club, many home games)
- games.away_club_id   → clubs.club_id  (one club, many away games)
- appearances.game_id        → games.game_id      (one game, many appearances)
- appearances.player_id      → players.player_id  (one player, many appearances)
- appearances.player_club_id → clubs.club_id      (one club, many appearances)

  Decision: keep club games only. National team IDs aren't in clubs.

```
competitions
   ↑ competition_id
   ├── clubs.domestic_competition_id
   └── games.competition_id

clubs
   ↑ club_id
   ├── players.current_club_id
   ├── games.home_club_id
   ├── games.away_club_id
   └── appearances.player_club_id

games  ← appearances.game_id  
players ← appearances.player_id
```

## Per table
- **competitions**: PK competition_id. Drop: competition_code, domestic_league_code, country_id, url
- **clubs**: PK club_id. Drop: total_market_value, net_transfer_record, filename, url, club_code
- **players**: PK player_id. Drop: first_name, last_name, player_code, current_club_name,current_national_team_id
  current_club_domestic_competition_id, image_url, url
- **games**: PK game_id. Drop: home_club_name, away_club_name, competition_type, url, aggregate,
  home_club_formation, away_club_formation
- **appearances**: PK appearance_id. Drop: player_name, date, competition_id, player_current_club_id
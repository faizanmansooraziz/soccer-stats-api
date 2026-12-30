from pathlib import Path

import pandas as pd

DATA_DIR = Path(__file__).parent.parent / "data"
FILES = ["clubs.csv", "competitions.csv", "games.csv", "players.csv", "appearances.csv"]

for file in FILES:
    columns = pd.read_csv(DATA_DIR / file, nrows=0).columns.tolist()
    print(f"\n{file} ({len(columns)} columns)")
    for col in columns:
        print(f"  {col}")

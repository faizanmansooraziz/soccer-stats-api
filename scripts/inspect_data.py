from pathlib import Path

import pandas as pd

pd.set_option("display.max_columns", None)

# TODO: build DATA_DIR, the path to the data/ folder (Piece 1)
DATA_DIR = Path(__file__).parent.parent / "data"

# TODO: list of the 5 CSV file names
FILES = ["clubs.csv", "competitions.csv", "games.csv", "players.csv", "appearances.csv"]


def inspect(path):
    df = pd.read_csv(path)
    print(f"===== {path.name} =====")
    print(f"Shape:  {df.shape}")
    print("\nColumns and their types:")
    print(df.dtypes)
    print("\nColumns that have nulls:")
    nulls = df.isna().sum()
    print(nulls[nulls > 0])
    print("\nSample Rows:")
    print(df.head(3))
    print()


# TODO: loop over FILES and call inspect() on each full path

for file in FILES:
    inspect(DATA_DIR / file)

import pandas as pd
from sqlalchemy import create_engine

# Create engine pointing to a SQLite file database
engine = create_engine('sqlite:///mydatabase.db')  # note the triple slash

# Load CSV into a table called 'mytable'
df = pd.read_csv("sales.csv")
df.to_sql('sales', engine, index=False, if_exists='replace')

# Read SQL from external file
with open("query.sql") as f:
    query = f.read()

# Execute SQL query and return DataFrame
result = pd.read_sql(query, engine)


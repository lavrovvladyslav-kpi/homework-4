import time
import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.exc import OperationalError

USER = "user"
PASSWORD = "password"
PORT = 3307
HOST = "localhost"
DATABASE = "my_database"
QUERY = "SELECT * FROM titanic;"
MAX_RETRIES = 10;
RETRY_DELAY_SECONDS = 10;

def create_connection():
    connection_url = (
        f"mysql+mysqlconnector://{USER}:{PASSWORD}@{HOST}:{PORT}/{DATABASE}"
    )
    return create_engine(connection_url)

def read_titanic_data():
    conn = create_connection()

    for attempt in range(1, MAX_RETRIES + 1):
        try:
            return pd.read_sql(QUERY, con=conn) 
        except OperationalError:
            if attempt == MAX_RETRIES:
                raise

            print(
                f"MySQL is not ready yet. Retrying in {RETRY_DELAY_SECONDS} seconds "
                f"({attempt}/{MAX_RETRIES})..."
            )
            time.sleep(RETRY_DELAY_SECONDS)

def main():
    df = read_titanic_data()
    print(df)

if __name__ == "__main__":
    main()
import sys
sys.path.append('/home/jim')
import prefix_jw

## print('\n *** MUST BE in VIRTUAL ENVIRONMENT \n source .venv/bin/activate \n')

from typing import Generator

from sqlalchemy import create_engine
from sqlalchemy.orm import Session, sessionmaker

DATABASE_URL = "sqlite:///./shop.db"

engine = create_engine(
    DATABASE_URL,
    connect_args={"check_same_thread": False},
)

SessionLocal = sessionmaker(
    bind=engine,
    autoflush=False,
    autocommit=False,
)


def get_db() -> Generator[Session, None, None]:
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

#-------------------------------------------------------------
# M a i n   L i n e (added by jw)
#-------------------------------------------------------------
if __name__ == "__main__":
    #main()
    
    import sys
    sys.path.append('/home/jim')
    from end_jw import endit
    endit()

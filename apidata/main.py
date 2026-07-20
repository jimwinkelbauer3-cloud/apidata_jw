'''
# Activate the virtual environment
cd /home/jim/Documents/Python_Stuff/ArjanCodes/examples-main
source .venv/bin/activate

cd /home/jim/Documents/Python_Stuff/ArjanCodes/examples-main/2026/apidata
Run the server using the uvicorn command line tool:
=========================
uvicorn main:app --reload
 or
fastapi dev main.py
=========================
'''
import uvicorn

from database import engine
from db_models import Base
from fastapi import FastAPI
from routes import router

Base.metadata.create_all(bind=engine)

app = FastAPI(title="Shop API")
app.include_router(router)

@app.get("/")
async def root():
    return {"message": "Hello World from main.py by JimWink"}
    
#-------------------------------------------------------------
# M a i n   L i n e (added by jw)
#-------------------------------------------------------------
if __name__ == "__main__":
    #main()
    uvicorn.run("main:app", host="127.0.0.1", port=8000, reload=True)
    
    url = 'https://www.youtube.com/watch?v=rZpwFN_n2-g'
    print(f'\n😉 2026_apidata Utube {url = } \n ')
    
    import sys
    sys.path.append('/home/jim')
    from end_jw import endit
    endit()

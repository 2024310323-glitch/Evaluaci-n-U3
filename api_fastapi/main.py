from fastapi import FastAPI
from pydantic import BaseModel
from fastapi.middleware.cors import CORSMiddleware
import mysql.connector
from passlib.context import CryptContext

app = FastAPI()

pwd_context = CryptContext(schemes=["bcrypt"])

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

conexion = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="paquexpress"
)

cursor = conexion.cursor(dictionary=True)

class Usuario(BaseModel):
    nombre: str
    correo: str
    password: str

class Login(BaseModel):
    correo: str
    password: str

class Entrega(BaseModel):
    paquete_id: int
    usuario_id: int
    foto: str
    latitud: float
    longitud: float

@app.post("/registro")
def registro(user: Usuario):
    password = user.password[:72]
    hashed = pwd_context.hash(password)

    cursor.execute(
        "INSERT INTO usuarios (nombre, correo, password) VALUES (%s,%s,%s)",
        (user.nombre, user.correo, hashed)
    )
    conexion.commit()

    return {"mensaje": "Usuario registrado"}

@app.post("/login")
def login(data: Login):
    cursor.execute(
        "SELECT id, password FROM usuarios WHERE correo=%s",
        (data.correo,)
    )

    user = cursor.fetchone()

    if user and pwd_context.verify(data.password[:72], user["password"]):
        return {"mensaje": "Login correcto", "usuario_id": user["id"]}

    return {"mensaje": "Credenciales incorrectas"}

@app.get("/paquetes")
def paquetes():
    cursor.execute("SELECT * FROM paquetes")
    return cursor.fetchall()

@app.post("/entrega")
def entrega(data: Entrega):
    cursor.execute(
        """INSERT INTO entregas 
        (paquete_id, usuario_id, foto, latitud, longitud)
        VALUES (%s,%s,%s,%s,%s)""",
        (data.paquete_id, data.usuario_id, data.foto,
         data.latitud, data.longitud)
    )
    conexion.commit()

    return {"mensaje": "Entrega guardada"}

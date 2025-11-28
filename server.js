const express = require("express");
const cors = require('cors');

const alunoRoutes = require('./src/routes/aluno.routes');
const reservaRoutes = require('./src/routes/reserva.routes');
const salaRoutes = require('./src/routes/sala.routes')

const app = express();

app.use(express.json());
app.use(cors());

app.use(alunoRoutes);
app.use(reservaRoutes);
app.use(salaRoutes);


app.listen(3000, () => {
    console.log("Servidor Online na porta 3000");
});
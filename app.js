import express from "express"; 
import cors from "cors";


const app = express();

app.use(cors({
    origin: [
        "http://localhost:5173"
    ]
}));
app.use(express.json());
app.use(express.urlencoded({ extended:true }));


app.use((err, req, res, next) => {
    switch (err.code) {
        case "22P02":
            return res.status(400).send(err.message);
        case "23505":
            return res.status(400).send(err.message);
        case "23503":
            return res.status(400).send(err.detail);
        default:
            next(err);
    }
});

app.use((err, req, ers, next) => {
    console.error(err);
    req.status(500).send("Something is wrong.");
});

export default app;
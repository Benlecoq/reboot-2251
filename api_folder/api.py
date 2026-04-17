from fastapi import FastAPI
import pickle

app = FastAPI()

@app.get('/')
def root():
    return {'test':"ok"}



@app.get('/predict')
def predict(x1,x2,x3,x4):

    # load
    with open('models/model.pkl', 'rb') as f:
        model = pickle.load(f)

    prediction = model.predict([[float(x1),float(x2),float(x3),float(x4)]])

    return {"prediction": int(prediction[0])}

from flask import Flask, render_template, request, jsonify
import pickle
import pandas as pd

app = Flask(__name__)

mobile = pd.read_csv("cleaned_csv.csv")
model = pickle.load(open("mobile_price.pkl", "rb"))


@app.route("/")
def home():
    companies = sorted(mobile["Company Name"].unique())
    models = sorted(mobile["Model Name"].unique())
    processors = sorted(mobile["Processor"].unique())
    return render_template(
        "index.html",
        companies=companies,
        models=models,
        processors=processors,
    )


@app.route("/predict", methods=["POST"])
def predict():
    data = request.get_json()
    input_data = pd.DataFrame(
        [
            {
                "Company Name": data["company"],
                "Model Name": data["model"],
                "RAM": int(data["ram"]),
                "Front Camera": int(data["front"]),
                "Back Camera": int(data["back"]),
                "Processor": data["processor"],
                "Battery Capacity": int(data["battery"]),
                "Screen Size": float(data["screen"]),
            }
        ]
    )
    price = float(model.predict(input_data)[0])
    return jsonify({"price": round(price, 2)})


if __name__ == "__main__":
    app.run(debug=True, port=5001)

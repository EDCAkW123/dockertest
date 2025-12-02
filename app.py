from flask import Flask
import os

app = Flask(__name__)


@app.route("/")
def index():
    print("Runtime log: обработан запрос к /")
    return "Hello from Timeweb Apps demo!", 200


if __name__ == "__main__":
    port = int(os.getenv("PORT", 8000))
    print(f"Runtime log: приложение запускается на порту {port}")
    app.run(host="0.0.0.0", port=port)


# Import flask
import os
from flask import Flask

# Grab environmental variable with default of 5000
flaskPort = int(os.environ.get("FLASK_PORT", 5000))

# Declare app
app = Flask(__name__)

# Assign home route
@app.route("/")
def hello():
	return "Hello World!"

if __name__ == "__main__":
	app.run(host="0.0.0.0", port=flaskPort, debug=True)

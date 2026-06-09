from flask import Flask, jsonify, render_template_string
import os, socket, datetime

app = Flask(__name__)

HTML = """
<!DOCTYPE html>
<html>
<head>
  <title>DevOps App</title>
  <style>
    body { font-family: monospace; background: #0f172a; color: #94a3b8;
           display: flex; align-items: center; justify-content: center; height: 100vh; margin: 0; }
    .card { background: #1e293b; border: 1px solid #334155; border-radius: 12px; padding: 40px 60px; text-align: center; }
    h1 { color: #38bdf8; }
    .badge { background: #0ea5e9; color: #fff; border-radius: 6px; padding: 2px 10px; font-size: 0.8rem; }
  </style>
</head>
<body>
  <div class="card">
    <h1>🚀 DevOps Web App</h1>
    <p><span class="badge">RUNNING</span></p>
    <p>Host: <strong>{{ hostname }}</strong></p>
    <p>Version: <strong>{{ version }}</strong></p>
    <p>Time: <strong>{{ time }}</strong></p>
    <p>Environment: <strong>{{ env }}</strong></p>
  </div>
</body>
</html>
"""

@app.route("/")
def index():
    return render_template_string(HTML,
        hostname=socket.gethostname(),
        version=os.getenv("APP_VERSION", "1.0.0"),
        time=datetime.datetime.utcnow().strftime("%Y-%m-%d %H:%M:%S UTC"),
        env=os.getenv("APP_ENV", "production")
    )

@app.route("/health")
def health():
    return jsonify({"status": "healthy", "timestamp": datetime.datetime.utcnow().isoformat()})

@app.route("/metrics")
def metrics():
    return jsonify({"hostname": socket.gethostname(), "version": os.getenv("APP_VERSION", "1.0.0")})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.getenv("PORT", 5000)))

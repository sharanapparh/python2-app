from http.server import BaseHTTPRequestHandler, HTTPServer

class App(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b"Hello DevOps 🚀")

server = HTTPServer(("0.0.0.0", 3000), App)
server.serve_forever()

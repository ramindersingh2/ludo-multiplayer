package main

import (
	"log"
	"net/http"

	"github.com/ramisingh/ludo-app/internal/handler"
)

func main() {
	mux := http.NewServeMux()

	mux.HandleFunc("/health", handler.Health)
	mux.HandleFunc("/api/hello", handler.Hello)
	mux.HandleFunc("/ws", handler.WebSocket)

	log.Println("Server starting on :8080")
	if err := http.ListenAndServe(":8080", mux); err != nil {
		log.Fatalf("Server failed to start: %v", err)
	}
}

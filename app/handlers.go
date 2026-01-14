package main

import (
	"context"
	"encoding/json"
	"net/http"
	"time"

	"go.mongodb.org/mongo-driver/bson"
)

func healthHandler(w http.ResponseWriter, r *http.Request) {
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(map[string]string{
		"status": "ok",
	})
}

func usersHandler(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()

	switch r.Method {
	case http.MethodPost:
		var user User
		json.NewDecoder(r.Body).Decode(&user)
		result, _ := userCollection.InsertOne(ctx, user)
		json.NewEncoder(w).Encode(result)

	case http.MethodGet:
		cursor, _ := userCollection.Find(ctx, bson.M{})
		var users []User
		cursor.All(ctx, &users)
		json.NewEncoder(w).Encode(users)

	default:
		w.WriteHeader(http.StatusMethodNotAllowed)
	}
}

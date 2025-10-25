package db

import (
    "database/sql"
    _ "github.com/go-sql-driver/mysql"
    "freelance-gig-exchange/internal/config"
)

var DB *sql.DB

func InitDB() error {
    dataSource, err := config.LoadConfig()
    if err != nil {
        return err
    }
    DB, err = sql.Open("mysql", dataSource)
    if err != nil {
        return err
    }
    return DB.Ping()
}
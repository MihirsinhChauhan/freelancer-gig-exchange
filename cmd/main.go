package main

import (
    "log"

    "github.com/charmbracelet/bubbletea"
    "freelance-gig-exchange/internal/db"
    "freelance-gig-exchange/internal/ui"
)

func main() {
    if err := db.InitDB(); err != nil {
        log.Fatal("Database connection failed:", err)
    }
    p := tea.NewProgram(ui.InitialModel())
    if err := p.Start(); err != nil {
        log.Fatal(err)
    }
}
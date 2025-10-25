package models

type Client struct {
    ClientID  int
    Name      string
    Password  string
    JoinDate  string
}

type Freelancer struct {
    FreelancerID int
    Name         string
    Email        string
    Skills       string
    JoinDate     string
}

type Gig struct {
    GigID      int
    Title      string
    Description string
    Deadline   string
    ClientID   int
}
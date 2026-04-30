package auth

default allow = false

allow if input.user == "admin"

allow if {
  input.user == "student"
  input.action == "read"
}
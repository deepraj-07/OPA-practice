# OPA Policy Tests for auth.rego
# These tests validate that the authorization policy works as expected
# Run with: opa test . -v

package auth

# Test 1: Admin can read
# Expected: allow should be true (admin has access to any action)
test_admin_can_read {
  allow with input as {
    "user": "admin",
    "action": "read"
  }
}

# Test 2: Admin can write
# Expected: allow should be true (admin has access to any action)
test_admin_can_write {
  allow with input as {
    "user": "admin",
    "action": "write"
  }
}

# Test 3: Student can read
# Expected: allow should be true (student has read permission)
test_student_can_read {
  allow with input as {
    "user": "student",
    "action": "read"
  }
}

# Test 4: Student CANNOT write
# Expected: allow should be false (student only has read permission)
test_student_cannot_write {
  not allow with input as {
    "user": "student",
    "action": "write"
  }
}

# Test 5: Unknown user cannot access
# Expected: allow should be false (default is deny)
test_unknown_user_denied {
  not allow with input as {
    "user": "unknown",
    "action": "read"
  }
}

# Test 6: HOD can read
# Expected: allow should be true (HOD has read permission)
test_hod_can_read {
  allow with input as {
    "user": "HOD",
    "action": "read"
  }
}

# Test 7: HOD CANNOT write
# Expected: allow should be false (HOD only has read permission)
test_hod_cannot_write {
  not allow with input as {
    "user": "HOD",
    "action": "write"
  }
}

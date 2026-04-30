# OPA Policy Tests for auth.rego
# These tests validate that the authorization policy works as expected
# Run with: opa test *.rego -v
# 
# Important: Use data.auth.allow to reference the allow rule from auth.rego package
# Note: The 'if' keyword is required before rule body in newer OPA versions

package auth

# Test 1: Admin can read
# Expected: PASS - admin has access to any action
test_admin_can_read if {
  data.auth.allow with input as {
    "user": "admin",
    "action": "read"
  }
}

# Test 2: Admin can write
# Expected: PASS - admin has access to any action
test_admin_can_write if {
  data.auth.allow with input as {
    "user": "admin",
    "action": "write"
  }
}

# Test 3: Student can read
# Expected: PASS - student has read permission
test_student_can_read if {
  data.auth.allow with input as {
    "user": "student",
    "action": "read"
  }
}

# Test 4: Student CANNOT write
# Expected: PASS - student only has read permission, not write
test_student_cannot_write if {
  not data.auth.allow with input as {
    "user": "student",
    "action": "write"
  }
}

# Test 5: Unknown user denied
# Expected: PASS - unknown user should be denied (default deny)
test_unknown_user_denied if {
  not data.auth.allow with input as {
    "user": "unknown",
    "action": "read"
  }
}

# Test 6: HOD can read
# Expected: PASS - HOD has read permission
test_hod_can_read if {
  data.auth.allow with input as {
    "user": "HOD",
    "action": "read"
  }
}

# Test 7: HOD CANNOT write
# Expected: PASS - HOD only has read permission, not write
test_hod_cannot_write if {
  not data.auth.allow with input as {
    "user": "HOD",
    "action": "write"
  }
}

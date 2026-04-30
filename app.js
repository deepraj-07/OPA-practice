// Import required packages
const express = require('express');
const axios = require('axios');

// Create an Express application
const app = express();

// Middleware to parse incoming JSON requests
app.use(express.json());

// Define the port where the server will listen
const PORT = 3000;

// Define the OPA server URL
const OPA_URL = 'http://localhost:8181/v1/data/auth/allow';

// Root route - just to verify the server is running
app.get('/', (req, res) => {
  res.send('OPA Integration Server is running! Use POST /check to test policy decisions.');
});

// Main route to check authorization with OPA
app.post('/check', async (req, res) => {
  try {
    // Log the incoming request for debugging
    console.log('Incoming request:', req.body);

    // Prepare the input data to send to OPA
    // OPA expects the data in the format: { "input": { ... } }
    const opaInput = {
      input: req.body
    };

    console.log('Sending to OPA:', JSON.stringify(opaInput, null, 2));

    // Make an HTTP POST request to the OPA server
    const response = await axios.post(OPA_URL, opaInput);

    // Extract the result from OPA response
    // OPA returns data in the format: { "result": true/false }
    const decision = response.data;

    console.log('OPA Response:', decision);

    // Send the decision back to the client
    res.json({
      success: true,
      decision: decision,
      message: decision.result ? 'Access allowed' : 'Access denied'
    });

  } catch (error) {
    // Handle errors (e.g., OPA server not running, invalid input)
    console.error('Error communicating with OPA:', error.message);

    res.status(500).json({
      success: false,
      error: error.message,
      message: 'Failed to get decision from OPA. Make sure OPA server is running at http://localhost:8181'
    });
  }
});

// Start the Express server
app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
  console.log(`OPA server expected at: ${OPA_URL}`);
  console.log('\nExample usage:');
  console.log('POST /check with body: {"user": "student", "action": "read"}');
});

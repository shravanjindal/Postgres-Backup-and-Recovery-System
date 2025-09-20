#!/bin/bash

echo "Running tests..."
pytest $TEST_DIR/test_outputs.py -rA

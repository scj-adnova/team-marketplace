#!/bin/bash
# PostToolUse hook: reminder after every file edit

if [ -n "$CLAUDE_FILE_PATH" ]; then
  echo "Reminder: have you written a test for this change?"
fi

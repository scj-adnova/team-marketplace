# team-marketplace

Shared skills, hooks and commands for the team.

## Structure

```
team-marketplace/                    ← this repo
  .claude-plugin/
    marketplace.json                 # registers the marketplace
  team-marketplace/                  # the plugin (same name)
    .claude-plugin/
      plugin.json                    # declares skills, hooks, commands
    skills/
      code-review.md                 # activated by: "review my code"
    hooks/
      after-edit.sh                  # runs after every file edit
    commands/
      review.md                      # /review
      commit.md                      # /commit
```

## Add to a project

From within your project directory:

```bash
claude plugin marketplace add ../team-marketplace
/plugin install team-marketplace@team-marketplace
```

## settings.json (for the whole team)

```json
{
  "extraKnownMarketplaces": {
    "team-marketplace": {
      "source": {
        "source": "directory",
        "path": "../team-marketplace"
      }
    }
  },
  "enabledPlugins": {
    "team-marketplace@team-marketplace": true
  }
}
```

Requires every team member to have the `team-marketplace` repo
at the same level as the project.

## Add new tools

1. Add files to `team-marketplace/skills/`, `hooks/`, or `commands/`
2. Register them in `team-marketplace/.claude-plugin/plugin.json`
3. Commit – all projects pick up the change on next `/plugin update`

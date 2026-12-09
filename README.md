# Homebrew tap

Install the sermon search API:

```sh
brew install drschille/tap/message-ai-search
message-search
```

On first launch, the command unpacks the bundled sermon corpus, imports it into a local SQLite database, and starts the API at `http://127.0.0.1:8987`. Data persists in the user's application data directory.

To install the execution planner:

```sh
brew install drschille/tap/execution-plan
execution-plan init ./planning
```

If Homebrew asks you to review a formula before installing it, review the corresponding file in `Formula/`, then use `brew trust --formula <formula>`.

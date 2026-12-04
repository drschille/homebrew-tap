# Homebrew tap for Execution Plan

Install the CLI and start a local board:

```sh
brew install drschille/tap/execution-plan
execution-plan init ./planning
```

If Homebrew asks you to review the formula before installing it, review
[`Formula/execution-plan.rb`](Formula/execution-plan.rb), then run
`brew trust --formula drschille/tap/execution-plan`.

Use `--outline outline.json` to initialize from an approved outline.
See the [Execution Plan repository](https://github.com/drschille/execution-plan)
for the plan format and skill workflow.

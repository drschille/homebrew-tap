class ExecutionPlan < Formula
  desc "Local execution planner and dependency board for Git projects"
  homepage "https://github.com/drschille/execution-plan"
  url "https://github.com/drschille/execution-plan/releases/download/v0.6.1/execution-plan-0.6.1-source.tar.gz"
  sha256 "1655796f58d0602a2100cb366cee5ffa889fb59c0bd2b0b25da16e4b79d473da"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "execution_plan_cli.py", "initialize.py", "serve.py",
                    "dependency_plan.py", "repository_plan.py", "dependency-graph.html",
                    "dependency-graph.css", "dependency-graph.js", "setup.html", "skills"
    pkgshare.install "examples", "THIRD-PARTY-NOTICES"
    (bin/"execution-plan").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/execution_plan_cli.py" "$@"
    SH
  end

  test do
    assert_match "execution-plan #{version}", shell_output("#{bin}/execution-plan --version")
    system bin/"execution-plan", "init", "--no-serve", "--outline",
           pkgshare/"examples/community-garden.json"
    assert_path_exists testpath/"plan.json"
    assert_path_exists testpath/".agents/skills/project-breakdown/SKILL.md"
    system bin/"execution-plan", "update"
    assert_path_exists testpath/"dependency-graph.html"
    assert_path_exists testpath/"dependency-graph.css"
    assert_path_exists testpath/"dependency-graph.js"
  end
end

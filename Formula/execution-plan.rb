class ExecutionPlan < Formula
  desc "Local execution planner and dependency board for Git projects"
  homepage "https://github.com/drschille/execution-plan"
  url "https://github.com/drschille/execution-plan/releases/download/v0.3.0/execution-plan-0.3.0-source.tar.gz"
  sha256 "abae3407da44d05483d8ef1ecc7568f335fbff8e9d2cacff6ebba8f1f1619406"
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
  end
end

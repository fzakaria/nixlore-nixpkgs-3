From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] More basic system tests
Date: Tue, 05 Sep 2017 23:10:25 +0000
Message-ID: <29040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29040
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- sysctl: Check that `boot.kernel.sysctl` commands are properly applied
- kernelParams: Ensure `boot.kernelParams` are applied
- environment: Create file directly in `/etc` and one in sub-directories and verify structure/content, `environment.sessionVariables` should show up in the environment

I declared all three of them release-blocking

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29040
base-commit: 7b397d1b561f9a76a303add6a84a194d7844f5c2

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: documentation missing for pull request template
Date: Fri, 25 Aug 2017 23:12:04 +0000
Message-ID: <28579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28579
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The TODO list in the pull request template does not explain itself properly or link to documentation so that new people can quickly figure out what is necessary to do:

-  `Tested using sandboxing`:  It is not clear for newcomers what this pratically mean. While there are links to the manual, the description of this option requires too much knowledge about low-level operating system details and nix. It also does concretely not explain what changes should be applied to enable sandboxing.
- `Tested via one or more NixOS test(s)` provides no explanation how to run these tests or how they work
- `Tested compilation of all pkgs that depend on this change using nix-shell -p nox --run "nox-review wip"`
  There is no indication how to use nox (in example it should be run against the uncommitted changes in the nixpkgs repo)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28579

From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP extend gitolite module to allow declarative configuration.
Date: Fri, 22 May 2015 20:56:03 +0000
Message-ID: <7949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7949
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to configure gitolite without the gitolite-admin repo.
Maybe this could break some old installations, but for me everything worked fine.
The only attribute that got changed is commonHooks which didn't work anyway (files couldn't be created, hooks had names with hashes, which made it hard to reference them in scripts/other hooks/etc).

feedback is appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7949
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

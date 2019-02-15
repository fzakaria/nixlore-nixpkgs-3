From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "shellFor: Don't suck in src to compare to deps. [Fixes #51079]"
Date: Fri, 15 Feb 2019 11:18:16 +0000
Message-ID: <55822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55822
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#54900

Apparently has some problems: https://github.com/NixOS/nixpkgs/pull/54901#issuecomment-463931836

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55822
base-commit: 1576c7474318dc7ef4f68258b5394aebc930d94b

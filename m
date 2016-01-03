From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freenet: rewrite wrapper to not depend on PATH
Date: Sun, 03 Jan 2016 14:38:46 +0000
Message-ID: <12107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12107
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewrite wrapper depended on `$PATH` containing bash and coreutils, so I've merged the wrapper and run script together and ensured that they don't. Can @spacekitteh test this, I've so far only tested that it starts.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12107
base-commit: a133ef9a0c866479d1b420549d4ce633e7b6f337

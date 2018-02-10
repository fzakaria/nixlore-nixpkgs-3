From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: make use of visible variable in doRename
Date: Sat, 10 Feb 2018 09:33:44 +0000
Message-ID: <34805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34805
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hooks up the `visible` argument to `doRename` in the `modules.nix` library since it was previously not used in the function. This argument determines whether the renamed option should be shown in the documentation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34805
base-commit: 08d140081660885320d630ff9d90d888f816f558

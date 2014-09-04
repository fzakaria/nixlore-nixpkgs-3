From: "ederoyd46" <ederoyd46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Sphinxsearch Linux
Date: Thu, 04 Sep 2014 12:22:49 +0000
Message-ID: <3965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3965
X-GitHub-Login: ederoyd46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed mysql dependency as it does not pick up the header files on Linux, even when specified explicitly in the config params.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3965
base-commit: 89eccb7fb0d10ae208df9b1c6eead8cbc654b32f

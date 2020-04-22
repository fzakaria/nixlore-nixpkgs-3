From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ldc: 1.17.0 -> 1.20.1"
Date: Wed, 22 Apr 2020 12:15:12 +0000
Message-ID: <85768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85768
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#85488

It broke builds because of the version difference in dmd, we can unrevert this in the dmd update PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85768
base-commit: 2319f0c168aa13a2be6f5b7876ed85b4f7d3792a

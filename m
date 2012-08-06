From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] django: Fix URL in src.
Date: Mon, 06 Aug 2012 12:23:45 +0000
Message-ID: <87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidentally left `${version}` in `url` but it didn't cause an error on my machine, as I used nix-prefetch-url with the correct URL.

This should be fixed by now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87
base-commit: 3e2e746d5aed8d7808d0716c440432e0e55d811e

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Update mailman, postorius, and hyperkitty to their respective latest versions
Date: Mon, 16 Dec 2019 18:24:14 +0000
Message-ID: <75782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75782
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this update broke the test suite of `postorious`. I have no idea why, but it seems like the suite attempts to connect to some local service that's not running in the Nix build sandbox.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75782
base-commit: 7891f3d7062ef606c68b2ca431c67dacf8b324fa

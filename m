From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-uhc: New version, disable broken platforms.
Date: Mon, 30 Mar 2015 17:22:26 +0000
Message-ID: <7087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7087
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the new version 1.1.8.10.

UHC support for i686 is broken upstream and is not going to be fixed soon, so I disabled it.

Darwin build in Nix is broken too, has some problems with libtool. I don't have a Mac, so I can't really investigate this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7087
base-commit: f2df60e2fbbd3a498e96528ffb9c23f40027ae7f

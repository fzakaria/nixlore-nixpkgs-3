From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: output base32 hash so output matches nix-build errors
Date: Mon, 22 Feb 2016 16:52:24 +0000
Message-ID: <13369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13369
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out hashFormat has never been set.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13369
base-commit: 2d2efceecbc364e4d114c83e8df8dc09d932d74d

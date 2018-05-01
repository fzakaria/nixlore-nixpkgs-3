From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixpkgs doc: add format Make target
Date: Tue, 01 May 2018 02:39:13 +0000
Message-ID: <39786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39786
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Now, running `make` from within the `nix-shell` will auto-format the Nixpkgs docs.

See https://github.com/NixOS/nixpkgs/pull/39700 for the results. When this merges, I'll run the makefile and commit the results. Until then, it isn't worth doing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39786
base-commit: 47b25136b19c57a9baf32bd13b5e6511ea8d8d97

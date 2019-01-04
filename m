From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: update CRAN and BIOC package sets
Date: Fri, 04 Jan 2019 19:14:43 +0000
Message-ID: <53414.patch.927ac0a99fb7@nixpkgs.nixlore.dev>
In-Reply-To: <53414@nixpkgs.nixlore.dev>
References: <53414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53414/commits/927ac0a99fb766d5b1b57f455ee4711225f9225d
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix | 3274 +++++++++---------
 pkgs/development/r-modules/cran-packages.nix |  746 ++--
 2 files changed, 2064 insertions(+), 1956 deletions(-)

[nixlore: this patch is 1170327 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/927ac0a99fb766d5b1b57f455ee4711225f9225d.patch

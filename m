From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: regenerate CRAN and BIOC packages
Date: Thu, 09 Jul 2015 14:12:42 +0000
Message-ID: <8721.patch.bb2b683e631d@nixpkgs.nixlore.dev>
In-Reply-To: <8721@nixpkgs.nixlore.dev>
References: <8721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8721/commits/bb2b683e631dff0d10a235e9c6f3aa688ac79884
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |  319 +++---
 pkgs/development/r-modules/cran-packages.nix | 1065 +++++++++---------
 pkgs/development/r-modules/default.nix       |    3 -
 3 files changed, 708 insertions(+), 679 deletions(-)

[nixlore: this patch is 734916 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/bb2b683e631dff0d10a235e9c6f3aa688ac79884.patch

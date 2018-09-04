From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] R: update CRAN and BIOC package sets
Date: Tue, 04 Sep 2018 21:52:35 +0000
Message-ID: <46069.patch.cac5c9401e7d@nixpkgs.nixlore.dev>
In-Reply-To: <46069@nixpkgs.nixlore.dev>
References: <46069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46069/commits/cac5c9401e7d17db94bf5c0b6e0df9e38e497cc8
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/pull/49430.
---
 .../r-modules/bioc-annotation-packages.nix    |  298 +-
 .../r-modules/bioc-experiment-packages.nix    |  164 +-
 pkgs/development/r-modules/bioc-packages.nix  | 1539 +++---
 pkgs/development/r-modules/cran-packages.nix  | 4902 +++++++++--------
 pkgs/development/r-modules/default.nix        |    6 -
 5 files changed, 3806 insertions(+), 3103 deletions(-)

[nixlore: this patch is 2694429 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cac5c9401e7d17db94bf5c0b6e0df9e38e497cc8.patch

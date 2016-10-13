From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] generate new r packages
Date: Thu, 13 Oct 2016 21:22:04 +0000
Message-ID: <19532.patch.337893142e3e@nixpkgs.nixlore.dev>
In-Reply-To: <19532@nixpkgs.nixlore.dev>
References: <19532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19532/commits/337893142e3e0f5fb0d0c8aaeb6db73ee69ce9a5
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix  |  128 +-
 pkgs/development/r-modules/cran-packages.nix  | 7766 ++++++++++-------
 .../r-modules/irkernel-packages.nix           |    2 +-
 3 files changed, 4495 insertions(+), 3401 deletions(-)

[nixlore: this patch is 2009327 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/irkernel-packages.nix b/pkgs/development/r-modules/irkernel-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/337893142e3e0f5fb0d0c8aaeb6db73ee69ce9a5.patch

From: =?utf-8?q?Philipp_Steinpa=C3=9F?= <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: update package set The CRAN snapshot is at 2018-10-25. Bioc is still at 3.8
Date: Fri, 26 Oct 2018 20:07:12 +0000
Message-ID: <49188.patch.10741259c0e7@nixpkgs.nixlore.dev>
In-Reply-To: <49188@nixpkgs.nixlore.dev>
References: <49188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49188/commits/10741259c0e76c851177bd81d982036ad9a1f8c8
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  292 +-
 .../r-modules/bioc-experiment-packages.nix    |  161 +-
 pkgs/development/r-modules/bioc-packages.nix  | 1523 +++---
 pkgs/development/r-modules/cran-packages.nix  | 4755 +++++++++--------
 4 files changed, 3696 insertions(+), 3035 deletions(-)

[nixlore: this patch is 2644775 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/10741259c0e76c851177bd81d982036ad9a1f8c8.patch

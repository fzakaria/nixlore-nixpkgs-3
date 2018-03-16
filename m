From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] R: update the CRAN and BIOC package sets
Date: Fri, 16 Mar 2018 16:22:16 +0000
Message-ID: <37180.patch.52dce0fb3898@nixpkgs.nixlore.dev>
In-Reply-To: <37180@nixpkgs.nixlore.dev>
References: <37180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37180/commits/52dce0fb38987cd87cab91db1150bfe192f6c3bb
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |    1 +
 pkgs/development/r-modules/bioc-packages.nix  |   88 +-
 pkgs/development/r-modules/cran-packages.nix  | 1105 +++++++++--------
 3 files changed, 643 insertions(+), 551 deletions(-)

[nixlore: this patch is 776805 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/52dce0fb38987cd87cab91db1150bfe192f6c3bb.patch

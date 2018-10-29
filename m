From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Generate other packages; test-evaluation.nix passes now
Date: Mon, 29 Oct 2018 23:26:50 +0000
Message-ID: <49430.patch.ddc2a4ecea88@nixpkgs.nixlore.dev>
In-Reply-To: <49430@nixpkgs.nixlore.dev>
References: <49430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49430/commits/ddc2a4ecea88c1cb3019fb7a1f8fb63434ca24ad
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  298 ++--
 .../r-modules/bioc-experiment-packages.nix    |  164 +-
 pkgs/development/r-modules/bioc-packages.nix  | 1539 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  |   62 +-
 pkgs/development/r-modules/default.nix        |    6 -
 5 files changed, 1113 insertions(+), 956 deletions(-)

[nixlore: this patch is 686073 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ddc2a4ecea88c1cb3019fb7a1f8fb63434ca24ad.patch

From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: regenerate CRAN and BIOC packages
Date: Wed, 29 Jul 2015 07:04:06 +0000
Message-ID: <9037.patch.25dd66127532@nixpkgs.nixlore.dev>
In-Reply-To: <9037@nixpkgs.nixlore.dev>
References: <9037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9037/commits/25dd661275326557b829b85e808fcb98142f847b
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix | 230 ++---
 pkgs/development/r-modules/cran-packages.nix | 891 +++++++++++--------
 2 files changed, 627 insertions(+), 494 deletions(-)

[nixlore: this patch is 622225 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/25dd661275326557b829b85e808fcb98142f847b.patch

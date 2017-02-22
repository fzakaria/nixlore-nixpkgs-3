From: "Luke Gorrie" <luke@snabb.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules/README.md: mention generate-shell.nix
Date: Wed, 22 Feb 2017 04:56:49 +0000
Message-ID: <23069.patch.a000ec038e5f@nixpkgs.nixlore.dev>
In-Reply-To: <23069@nixpkgs.nixlore.dev>
References: <23069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23069/commits/a000ec038e5f3d76e04ed45b79f15f709a052d59
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/README.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/README.md b/pkgs/development/r-modules/README.md
index cb962e138c50..0d9c1490d2b9 100644
--- a/pkgs/development/r-modules/README.md
+++ b/pkgs/development/r-modules/README.md
@@ -87,6 +87,8 @@ this into your user profile.
 ## Updating the package set
 
 ```bash
+nix-shell generate-shell.nix
+
 Rscript generate-r-packages.R cran  > cran-packages.nix.new
 mv cran-packages.nix.new cran-packages.nix
 

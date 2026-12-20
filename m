From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sillytavern: 1.19.1 -> 1.20.1
Date: Sun, 20 Dec 2026 21:16:24 +0000
Message-ID: <605219.patch.3f2553ec0862@nixpkgs.nixlore.dev>
In-Reply-To: <605219@nixpkgs.nixlore.dev>
References: <605219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605219/commits/3f2553ec0862b4bbd6b0cc798ddee97327da255f
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sillytavern/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
index 4fbd855a13a5..afb9f6c0e22b 100644
--- a/pkgs/by-name/si/sillytavern/package.nix
+++ b/pkgs/by-name/si/sillytavern/package.nix
@@ -5,15 +5,15 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "sillytavern";
-  version = "1.19.1";
+  version = "1.20.1";
 
   src = fetchFromGitHub {
     owner = "SillyTavern";
     repo = "SillyTavern";
     tag = finalAttrs.version;
-    hash = "sha256-igzzV64pqD7d5nyFMuAbagTTuKY8m/BC3FKKjpi90IU=";
+    hash = "sha256-bXFArZvq7LFjTFJ2fzm+8gmytCi0X2xTEkM2VOKbeSM=";
   };
-  npmDepsHash = "sha256-DL+4AP7EVHdeKzuuxiTJQJJleXihkiow98OojTf1Uqs=";
+  npmDepsHash = "sha256-dYTXh7F7tdCFIDN3uh7XjB5N30QmQ8ls9JB1Pl6FvzM=";
 
   dontNpmBuild = true;
 

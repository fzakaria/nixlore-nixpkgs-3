From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] tether: 0.3.9 -> 0.3.10
Date: Sat, 21 Nov 2026 12:32:08 +0000
Message-ID: <591265.patch.358faf1d8b32@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/358faf1d8b32a99952ae5d95356df221bec5afcd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tether/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tether/package.nix b/pkgs/by-name/te/tether/package.nix
index 3a5fabab6548..869ce0a7a6ae 100644
--- a/pkgs/by-name/te/tether/package.nix
+++ b/pkgs/by-name/te/tether/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tether";
-  version = "0.3.9";
+  version = "0.3.10";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "zackb";
     repo = "tether";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a9zGlLTi9JSt/ZZzuXrKZeDR7wHKl9KYmyrJ3OKuP1Y=";
+    hash = "sha256-/pqIH/6jTvZp5d+7uGzPGmVKDlpxgR9t7Lh6P40v5WI=";
   };
 
   postPatch = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: 2.7.9 -> 2.7.12
Date: Wed, 30 Dec 2026 21:25:05 +0000
Message-ID: <609581.patch.017839617de8@nixpkgs.nixlore.dev>
In-Reply-To: <609581@nixpkgs.nixlore.dev>
References: <609581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609581/commits/017839617de8e47b06765d7d6e46e67e931dfb01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tandoor-recipes/common.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tandoor-recipes/common.nix b/pkgs/by-name/ta/tandoor-recipes/common.nix
index 741098c07557..9c8485510701 100644
--- a/pkgs/by-name/ta/tandoor-recipes/common.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/common.nix
@@ -1,15 +1,15 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "2.7.9";
+  version = "2.7.12";
 
   src = fetchFromGitHub {
     owner = "TandoorRecipes";
     repo = "recipes";
     tag = version;
-    hash = "sha256-rRfqhSXCYUU3KlBlAYtAtbibGe/nqm4Oe2v12m9xn44=";
+    hash = "sha256-gKsQ9POyQfNtQWvcDJrWSd8I0eC5C/G/nGsDS9mZfbE=";
   };
 
-  yarnHash = "sha256-Y3eCaVusnVIK6zLY59HNq3k7V0NE6hUuS7gMGBGGpe8=";
+  yarnHash = "sha256-QToT5YrJ2ebDnA4s7d1SLPZV/7/Zh2a91Shq6TvUMnk=";
 
   meta = {
     homepage = "https://tandoor.dev/";

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highlight: 4.22 -> 4.23
Date: Fri, 01 Jan 2027 17:59:34 +0000
Message-ID: <610235.patch.683ce9a0f498@nixpkgs.nixlore.dev>
In-Reply-To: <610235@nixpkgs.nixlore.dev>
References: <610235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610235/commits/683ce9a0f49857dc4fdc78998c7a1586ff6c7dbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/highlight/package.nix b/pkgs/by-name/hi/highlight/package.nix
index 70f4b9658470..f0d22260c728 100644
--- a/pkgs/by-name/hi/highlight/package.nix
+++ b/pkgs/by-name/hi/highlight/package.nix
@@ -16,7 +16,7 @@ let
   lua = lua5_2_compat;
   self = stdenv.mkDerivation (finalAttrs: {
     pname = "highlight";
-    version = "4.22";
+    version = "4.23";
 
     strictDeps = true;
     __structuredAttrs = true;
@@ -25,7 +25,7 @@ let
       owner = "saalen";
       repo = "highlight";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-tfWCQVebU54dZsnfiU92oBHgwS0l2npY6+EyuIiINAM=";
+      hash = "sha256-+YJcSuP7SOckpajD/m8XZE2+QlmgU+MgL9MhU1s7mUI=";
     };
 
     enableParallelBuilding = true;

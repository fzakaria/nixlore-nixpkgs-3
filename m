From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jibri: 8.0-235-g87bcd3c -> 8.0-249-g77f6aa1
Date: Tue, 24 Nov 2026 07:55:28 +0000
Message-ID: <592464.patch.bd7f3ed2c3cf@nixpkgs.nixlore.dev>
In-Reply-To: <592464@nixpkgs.nixlore.dev>
References: <592464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592464/commits/bd7f3ed2c3cfc7ca4119bdb641a260d91ab17d36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jibri/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jibri/package.nix b/pkgs/by-name/ji/jibri/package.nix
index 038f28deeb2e..b05fac31975c 100644
--- a/pkgs/by-name/ji/jibri/package.nix
+++ b/pkgs/by-name/ji/jibri/package.nix
@@ -25,10 +25,10 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jibri";
-  version = "8.0-235-g87bcd3c";
+  version = "8.0-249-g77f6aa1";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jibri_${finalAttrs.version}-1_all.deb";
-    hash = "sha256-4OAe3Sfi7gXNqAY5GgyHDeA0BJeaTtYfOTiAeGnyhrU=";
+    hash = "sha256-9x/FLX7P91zrQVbanKYjkt8/1uldVxuspGccJ66xxn8=";
   };
 
   dontBuild = true;

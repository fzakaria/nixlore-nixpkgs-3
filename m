From: "Andrew Chambers" <ac@acha.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vo-amrwbenc: Fix an incorrect license.
Date: Mon, 01 Apr 2019 01:01:06 +0000
Message-ID: <58643.patch.dd458b43c9e0@nixpkgs.nixlore.dev>
In-Reply-To: <58643@nixpkgs.nixlore.dev>
References: <58643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58643/commits/dd458b43c9e06d8bc7cc8c9761cb5b8325b41663
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vo-amrwbenc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vo-amrwbenc/default.nix b/pkgs/development/libraries/vo-amrwbenc/default.nix
index 9e4ac7e22ca9..1a900c3135ca 100644
--- a/pkgs/development/libraries/vo-amrwbenc/default.nix
+++ b/pkgs/development/libraries/vo-amrwbenc/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = https://sourceforge.net/projects/opencore-amr/;
     description = "VisualOn Adaptive Multi Rate Wideband (AMR-WB) encoder";
-    license = "stdenv.lib.licenses.apache";
+    license = stdenv.lib.licenses.asl20;
     maintainers = [ stdenv.lib.maintainers.Esteth ];
     platforms = stdenv.lib.platforms.unix;
   };

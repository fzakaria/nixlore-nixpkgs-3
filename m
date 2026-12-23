From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermouth: 2.10.0 -> 2.11.0
Date: Wed, 23 Dec 2026 05:51:31 +0000
Message-ID: <606286.patch.f8076e45d73f@nixpkgs.nixlore.dev>
In-Reply-To: <606286@nixpkgs.nixlore.dev>
References: <606286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606286/commits/f8076e45d73f412dffe52007cfaf6f2329184446
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermouth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vermouth/package.nix b/pkgs/by-name/ve/vermouth/package.nix
index cab6c6cb9341..4d27e3d1004c 100644
--- a/pkgs/by-name/ve/vermouth/package.nix
+++ b/pkgs/by-name/ve/vermouth/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vermouth";
-  version = "2.10.0";
+  version = "2.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dekomote";
     repo = "vermouth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G7//CpWN6Rr7IBH+/dxQ/L14iABlUpkvYEbv4F08BYs=";
+    hash = "sha256-V68oo4Cb2RhGdSSYG/63UnLw1YpZI00OhBzxsWtA2Tw=";
   };
 
   nativeBuildInputs = [

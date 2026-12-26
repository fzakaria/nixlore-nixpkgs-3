From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homepage-dashboard: 2.10.0 -> 2.11.0
Date: Sat, 26 Dec 2026 05:25:49 +0000
Message-ID: <607524.patch.858c09955000@nixpkgs.nixlore.dev>
In-Reply-To: <607524@nixpkgs.nixlore.dev>
References: <607524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607524/commits/858c09955000501f92295feac52423331f67c7e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homepage-dashboard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index a5b1907dc7af..b054dc9502d7 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "homepage-dashboard";
-  version = "2.10.0";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "gethomepage";
     repo = "homepage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pezu9krkiHiOqU0eXft4y0eJAFoR1jYWOeZ6FbkNEHI=";
+    hash = "sha256-L2a8Px1GVmIfI1xGMt/uwkyC7llFVsA3e1xEIFls2as=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-HxBqjzHqBPO7ERr5F5s2iyPZkan0yHivERQd9KqYo1k=";
+    hash = "sha256-4CHaltzUSFEnt0UKYV4d7KebHOk0g9z+SwQ4UYejSoc=";
   };
 
   nativeBuildInputs = [

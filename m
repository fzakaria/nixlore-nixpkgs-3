From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: 44.262.1 -> 45.43.4
Date: Sat, 19 Dec 2026 05:10:17 +0000
Message-ID: <604519.patch.abfe93010ae4@nixpkgs.nixlore.dev>
In-Reply-To: <604519@nixpkgs.nixlore.dev>
References: <604519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604519/commits/abfe93010ae4c2b670c5d8abf1e2dbc44ea803e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renovate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 05ddb1b0282b..88ca12e99bdc 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "44.262.1";
+  version = "45.43.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-L3J3ATlm+kbVkX35aJjdGCzsUtZpYFCPanyu/eWpPH4=";
+    hash = "sha256-jhlektOQX3Lnbx3MwUbIstAXCyN2V/VcIHdvDfa9nsE=";
   };
 
   postPatch = ''
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-aXvcNgdIRB+0QudcJRJ6Tu9z7T8OAqupGHYxGBdpDgg=";
+    hash = "sha256-cMDM3OSImMh7+I1p/2pInZtl7bJGpxklUSr00SUVUmY=";
   };
 
   env.COREPACK_ENABLE_STRICT = 0;

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/80] cf: 1.0.0-rc.7 -> 1.1.0
Date: Wed, 16 Dec 2026 21:30:47 +0000
Message-ID: <603416.patch.7fd5d7ad765e@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/7fd5d7ad765ee53a079d9d2c2921e251cf78929a
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index 192be198a861..d7f632f38bef 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cf";
-  version = "1.0.0-rc.7";
+  version = "1.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cloudflare";
     repo = "cf";
     tag = "cf@${finalAttrs.version}";
-    hash = "sha256-jUInQ3M2I7GdndCr0NXSb/+kt4PZCKsET25OSjd6dzQ=";
+    hash = "sha256-jfNIYcQX8wjl95pFSoJY5glhzVMoSB6myfqDED9EnoM=";
   };
 
   pnpmWorkspaces = [ "cf" ];
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-MuqBC5x4bcJryxOGVY4yOMmeOfHV84ZvhgaHLqj6Bdk=";
+    hash = "sha256-a7XVbXtHBFxu/qfU6XIHuEVOO2j37iISoBi7RhdjN/8=";
   };
 
   nativeBuildInputs = [

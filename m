From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-verify: 3.0.0 -> 3.0.1
Date: Mon, 21 Dec 2026 11:10:53 +0000
Message-ID: <605445.patch.11d672c8dc4d@nixpkgs.nixlore.dev>
In-Reply-To: <605445@nixpkgs.nixlore.dev>
References: <605445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605445/commits/11d672c8dc4d7fb633435fbdb957fc4682189d98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-verify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-verify/package.nix b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
index c33740d6dba5..bbca13b19298 100644
--- a/pkgs/by-name/gi/gitlab-ci-verify/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-ci-verify";
-  version = "3.0.0";
+  version = "3.0.1";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "timo-reymann";
     repo = "gitlab-ci-verify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7Q0yO3/MOjz/aA/fAL4B9K+2Cw5xAxuldDjarlDEhOI=";
+    hash = "sha256-1UB0msIgZWBzYHfz08EbDbMhY833CMrWa55hWsklyTI=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-Ie/IgbFlz838KfBi7Teqy6V0Mpl8b6PnBL8GzM9juHI=";
+  vendorHash = "sha256-yMPL4taVdF7PYaJIvprM8UCQ4t0UMnxt6nPGrYuuq6c=";
 
   ldflags = [
     "-s"

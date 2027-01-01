From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: 1.14.12 -> 1.14.13
Date: Fri, 01 Jan 2027 11:49:46 +0000
Message-ID: <610118.patch.d714ecc8ba6d@nixpkgs.nixlore.dev>
In-Reply-To: <610118@nixpkgs.nixlore.dev>
References: <610118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610118/commits/d714ecc8ba6d532c75779ef4f022c3c835463df5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SagerNet/sing-box/compare/v1.14.12...v1.14.13
(cherry picked from commit 2a5d4db68fb9ffc6a9b6f3f3bb68ae67c6fa323c)
---
 pkgs/by-name/si/sing-box/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index d426e81dc713..6365bcc939c3 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -19,7 +19,7 @@ assert lib.assertMsg (
 buildGoModule (finalAttrs: {
   pname = "sing-box";
   # NOTE: also update cronet-go
-  version = "1.14.12";
+  version = "1.14.13";
 
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     owner = "SagerNet";
     repo = "sing-box";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CcU9GuVO1aWV5kJ7lrA555YpBuV3Zqf0lmMTdj/PZO0=";
+    hash = "sha256-sLqmPVL5M2MJ/oXQE1lIwIaRIgeSBacvxze7tjCItx4=";
   };
 
   # Remove distrusted CA certificates from the embedded root stores.
@@ -42,7 +42,7 @@ buildGoModule (finalAttrs: {
       common/certificate/{mozilla,chrome}.go
   '';
 
-  vendorHash = "sha256-q2vvJn8kZ12ZQW/AcHoLN01EnQ175cHFhtl0Y1DFGYk=";
+  vendorHash = "sha256-ibrm/I0ska12reg+SJIZ16XcgtJ0d59mda9BIa1TFz4=";
 
   tags = [
     "with_gvisor"

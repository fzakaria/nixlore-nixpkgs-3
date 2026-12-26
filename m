From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctx7: 0.13.3 -> 0.13.9
Date: Sat, 26 Dec 2026 15:11:36 +0000
Message-ID: <607669.patch.8898d6ff61d9@nixpkgs.nixlore.dev>
In-Reply-To: <607669@nixpkgs.nixlore.dev>
References: <607669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607669/commits/8898d6ff61d9aa70180405fa73ae791c90634a79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctx7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ct/ctx7/package.nix b/pkgs/by-name/ct/ctx7/package.nix
index f691a2307cc2..44c0189fe227 100644
--- a/pkgs/by-name/ct/ctx7/package.nix
+++ b/pkgs/by-name/ct/ctx7/package.nix
@@ -17,7 +17,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ctx7";
-  version = "0.13.3";
+  version = "0.13.9";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "upstash";
     repo = "context7";
     tag = "${finalAttrs.pname}@${finalAttrs.version}";
-    hash = "sha256-0fHp4vIyB1HrwsTmkebSe70eYVq0c1FTqX/e9MtECwM=";
+    hash = "sha256-dsZo5lDGQfokeCvJTFSiIi7aS8+AuO1b9ukg7fbYi2M=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-jvLNIFdr4tWkYVT4v4HwaaCw9d68KWIFpHRY5v3g+8g=";
+    hash = "sha256-CtzBxOJWPLnImnGOy1M6z5RgB4YA8g0q+bESbPd5mVQ=";
   };
 
   buildPhase = ''

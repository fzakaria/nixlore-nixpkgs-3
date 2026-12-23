From: "Yunrui Zhu" <122845086+zz0-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: 0.3.0-rc.4 -> 0.4.0-alpha.1
Date: Wed, 23 Dec 2026 20:10:01 +0000
Message-ID: <606605.patch.e2545737486f@nixpkgs.nixlore.dev>
In-Reply-To: <606605@nixpkgs.nixlore.dev>
References: <606605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606605/commits/e2545737486fa1c2cd3dd2c1033e5b04288a654f
X-GitHub-Login: zz0-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/deepseek-ai/deepseek-harness/compare/dsh-v0.3.0-rc.4...dsh-v0.4.0-alpha.1
Assisted-by: DeepSeek Harness 0.4.0-alpha.1 (deepseek-flash)
---
 pkgs/by-name/de/deepseek-harness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index f4f2c12a39d1..65e3593e6a66 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
-  version = "0.3.0-rc.4";
+  version = "0.4.0-alpha.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "deepseek-ai";
     repo = "deepseek-harness";
     tag = "dsh-v${finalAttrs.version}";
-    hash = "sha256-3jbAPnPdRI7RNo4X8sfSAkcPoTODgWOyXV/hmO30bCE=";
+    hash = "sha256-leV/YSUoDpRkjWo26Qzrgwp1dEl1uUvaNdLqQ0Gs6ps=";
 
     # Capture the commit hash at fetch time to avoid git build dependency
     leaveDotGit = true;
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-oevol6kvPwPsUuzVAzCaDhCf92OFB+hgJVa/0a/0GBg=";
+    hash = "sha256-H/Zn7G5JftRR2nVNnaHdBH67NSPlE149IUaHpLkx754=";
   };
 
   nativeBuildInputs = [

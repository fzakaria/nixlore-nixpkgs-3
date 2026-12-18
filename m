From: "filipe.mendespe" <filipe.mendespe@hes-so.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: 0.2.3-alpha.4 -> 0.3.0-rc.4
Date: Fri, 18 Dec 2026 15:27:43 +0000
Message-ID: <604258.patch.0b859958f271@nixpkgs.nixlore.dev>
In-Reply-To: <604258@nixpkgs.nixlore.dev>
References: <604258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604258/commits/0b859958f271daa3bb0df55184f4e53893a63f84
X-GitHub-Login: filipemendespe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/deepseek-ai/deepseek-harness/compare/dsh-v0.2.3-alpha.4...dsh-v0.3.0-rc.4
---
 pkgs/by-name/de/deepseek-harness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index 37cc7c3818cc..f4f2c12a39d1 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
-  version = "0.2.3-alpha.4";
+  version = "0.3.0-rc.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "deepseek-ai";
     repo = "deepseek-harness";
     tag = "dsh-v${finalAttrs.version}";
-    hash = "sha256-9Hn6XpHrMqI7WFmaluhd8YC8tnnSPpBjsOsbdh7zJjs=";
+    hash = "sha256-3jbAPnPdRI7RNo4X8sfSAkcPoTODgWOyXV/hmO30bCE=";
 
     # Capture the commit hash at fetch time to avoid git build dependency
     leaveDotGit = true;
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-jjLnXfSNWVmZRPiDV0/vyzFk+yDMg6XBz7G64ERY/uE=";
+    hash = "sha256-oevol6kvPwPsUuzVAzCaDhCf92OFB+hgJVa/0a/0GBg=";
   };
 
   nativeBuildInputs = [

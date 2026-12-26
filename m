From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] microsoft-gsl: 4.2.2 -> 5.0.1
Date: Sat, 26 Dec 2026 20:02:10 +0000
Message-ID: <607742.patch.0d33ca43f4e1@nixpkgs.nixlore.dev>
In-Reply-To: <607742@nixpkgs.nixlore.dev>
References: <607742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607742/commits/0d33ca43f4e1d07a4f9d4988bffa8bbed54cee5a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/microsoft/GSL/releases/tag/v5.0.0
https://github.com/microsoft/GSL/releases/tag/v5.0.1

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/mi/microsoft-gsl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-gsl/package.nix b/pkgs/by-name/mi/microsoft-gsl/package.nix
index f020188ad9c5..a209cb441be0 100644
--- a/pkgs/by-name/mi/microsoft-gsl/package.nix
+++ b/pkgs/by-name/mi/microsoft-gsl/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "microsoft-gsl";
-  version = "4.2.2";
+  version = "5.0.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Microsoft";
     repo = "GSL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nWPjUPDx6Wp2BkREkZV+Nr9AUeUzpKlQ5c1CPp2Ks+M=";
+    hash = "sha256-XpaDcqmjuYFgHSYqpp3b8VwmN29LloftU/81NNdYefU=";
   };
 
   nativeBuildInputs = [

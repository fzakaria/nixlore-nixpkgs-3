From: "Ben Knight" <benknight135@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.playwright: 1.65.2 -> 1.65.3
Date: Sat, 19 Dec 2026 13:28:13 +0000
Message-ID: <604656.patch.08fffe1431ff@nixpkgs.nixlore.dev>
In-Reply-To: <604656@nixpkgs.nixlore.dev>
References: <604656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604656/commits/08fffe1431ff0a63926007406abcb6ccea3bc76a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e799382273a63815cebd5443d6f492797c371c7)
---
 pkgs/development/python-modules/playwright/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index 5e03f9ad4d14..cd10b2f3dd60 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -30,14 +30,14 @@ in
 buildPythonPackage (finalAttrs: {
   pname = "playwright";
   # run ./pkgs/development/web/playwright/update.sh to update
-  version = "1.65.2";
+  version = "1.65.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "playwright-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rG23k2iAmbl5jeHSd424ss/AdW502YqocFuQN8u1WGM=";
+    hash = "sha256-QxW9maDwPPOqvzOXGReWjqNPPl4jnLBrj3de72pjTbI=";
   };
 
   patches = [

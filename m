From: "Ben Knight" <benknight135@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.playwright: 1.65.2 -> 1.65.3
Date: Sat, 28 Nov 2026 12:04:23 +0000
Message-ID: <594554.patch.1e799382273a@nixpkgs.nixlore.dev>
In-Reply-To: <594554@nixpkgs.nixlore.dev>
References: <594554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594554/commits/1e799382273a63815cebd5443d6f492797c371c7
X-GitHub-Login: benknight135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128120423.YNywqP2AhOm5RG-DUwoo-dw6-3eIU-cXLfQi14-8Y7M@z>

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

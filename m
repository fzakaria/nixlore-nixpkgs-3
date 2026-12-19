From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.playwright: 1.65.3 -> 1.66.1
Date: Sat, 19 Dec 2026 13:41:35 +0000
Message-ID: <604659.patch.f5954f80e3af@nixpkgs.nixlore.dev>
In-Reply-To: <604659@nixpkgs.nixlore.dev>
References: <604659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604659/commits/f5954f80e3af7b0a2108ecb993201118ae064dbb
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/microsoft/playwright-python/releases/tag/v1.66.0
https://github.com/microsoft/playwright-python/releases/tag/v1.66.1
---
 pkgs/development/python-modules/playwright/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index cd10b2f3dd60..2f7495b6db7c 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -30,14 +30,14 @@ in
 buildPythonPackage (finalAttrs: {
   pname = "playwright";
   # run ./pkgs/development/web/playwright/update.sh to update
-  version = "1.65.3";
+  version = "1.66.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "playwright-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QxW9maDwPPOqvzOXGReWjqNPPl4jnLBrj3de72pjTbI=";
+    hash = "sha256-k1gwLJs8e2QUVuwZWtwH79+JCOQNgLJ308odE2z5bzI=";
   };
 
   patches = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.aioswitcher: 6.8.1 -> 6.9.0
Date: Fri, 01 Jan 2027 23:56:23 +0000
Message-ID: <610364.patch.87a072d6c289@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/87a072d6c289cb2bc3515b04e4fb4de433c704ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioswitcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 000a7f3df96d..0e10a73bcd25 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioswitcher";
-  version = "6.8.1";
+  version = "6.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TomerFi";
     repo = "aioswitcher";
     tag = finalAttrs.version;
-    hash = "sha256-HWi0J5Udqi+2yVG9fuL0doAcDpP8YRw00HhVoeEj0r4=";
+    hash = "sha256-fed4ClrZZ9IPCiMd89uc/5kX3a87FYlXMUVT0WG1r8s=";
   };
 
   __darwinAllowLocalNetworking = true;

From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-audit: 3.9.0 -> 4.0.0
Date: Sat, 26 Dec 2026 04:13:44 +0000
Message-ID: <607505.patch.d14578ba218d@nixpkgs.nixlore.dev>
In-Reply-To: <607505@nixpkgs.nixlore.dev>
References: <607505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607505/commits/d14578ba218d9f39f5d26df0132666a52a27f3d6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jtesta/ssh-audit/compare/v3.9.0...v4.0.0

Changelog: https://github.com/jtesta/ssh-audit/releases/tag/v4.0.0
---
 pkgs/by-name/ss/ssh-audit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-audit/package.nix b/pkgs/by-name/ss/ssh-audit/package.nix
index 4ee8a23affdc..8127e81e4644 100644
--- a/pkgs/by-name/ss/ssh-audit/package.nix
+++ b/pkgs/by-name/ss/ssh-audit/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ssh-audit";
-  version = "3.9.0";
+  version = "4.0.0";
   pyproject = true;
 
   outputs = [
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "jtesta";
     repo = "ssh-audit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JWhKtQk9jLumblM3eKchPtlqeGgM+/NW7jZ7+dq6w3Y=";
+    hash = "sha256-d0T1bDknDpOYx/1jPjGPaoQIaEigFHeIQgG/QM/sNp0=";
   };
 
   build-system = with python3Packages; [ setuptools ];

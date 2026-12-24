From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gixy: 0.13.0 -> 0.13.1
Date: Thu, 24 Dec 2026 14:20:24 +0000
Message-ID: <606936.patch.deebdf2254aa@nixpkgs.nixlore.dev>
In-Reply-To: <606936@nixpkgs.nixlore.dev>
References: <606936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606936/commits/deebdf2254aab8ad7e5e0ee53461ec1ff23360b9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/MegaManSec/Gixy-Next/releases/tag/v0.13.1
---
 pkgs/by-name/gi/gixy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gixy/package.nix b/pkgs/by-name/gi/gixy/package.nix
index 3460956e68b8..77dfee345ffb 100644
--- a/pkgs/by-name/gi/gixy/package.nix
+++ b/pkgs/by-name/gi/gixy/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gixy";
-  version = "0.13.0";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MegaManSec";
     repo = "Gixy-Next";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/WbbZfEc27IWqTV/+w1LaLosfeYeYkHBLnSOnWn9mXo=";
+    hash = "sha256-LCiCalifhmCc5Tiwadq0s2FKGUHqXK1v+nZv2ZAzb6o=";
   };
 
   postPatch = ''

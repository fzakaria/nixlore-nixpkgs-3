From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.certbot: 5.10.0 -> 5.12.0
Date: Sat, 12 Dec 2026 15:20:26 +0000
Message-ID: <601400.patch.2faf1a9dd839@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/2faf1a9dd83921475372407ed0a04ec9df4d32ff
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152026.xWNdOxuw5WmcNCSrjQ7GaAilzAIRCtrtArrMd3dE2js@z>

Diff: https://github.com/certbot/certbot/compare/v5.10.0...v5.12.0

Changelog: https://github.com/certbot/certbot/blob/v5.12.0/certbot/CHANGELOG.md
---
 pkgs/development/python-modules/certbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
index ab0e48974883..2bfc922735a4 100644
--- a/pkgs/development/python-modules/certbot/default.nix
+++ b/pkgs/development/python-modules/certbot/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "certbot";
-  version = "5.10.0";
+  version = "5.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "certbot";
     repo = "certbot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+XPoVRF/1RgeETGHNIzgrojMAl2JWrJQ4B+EZn3u/40=";
+    hash = "sha256-x0DesrYsTuyGl5AwYdXUFndF1hmCx7pGfkY6DdPYut4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/certbot";

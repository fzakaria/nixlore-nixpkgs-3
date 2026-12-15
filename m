From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.certbot: 5.10.0 -> 5.12.0
Date: Tue, 15 Dec 2026 23:22:47 +0000
Message-ID: <602993.patch.e31a682973ad@nixpkgs.nixlore.dev>
In-Reply-To: <602993@nixpkgs.nixlore.dev>
References: <602993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602993/commits/e31a682973ad047ac329cedfd0852420a762f375
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/certbot/certbot/compare/v5.10.0...v5.12.0

Changelog: https://github.com/certbot/certbot/blob/v5.12.0/certbot/CHANGELOG.md
(cherry picked from commit 2faf1a9dd83921475372407ed0a04ec9df4d32ff)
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

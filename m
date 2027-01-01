From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.openccu-data: 2026.12.8 -> 2026.12.14
Date: Fri, 01 Jan 2027 14:22:29 +0000
Message-ID: <610166.patch.2c10c4cd560c@nixpkgs.nixlore.dev>
In-Reply-To: <610166@nixpkgs.nixlore.dev>
References: <610166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610166/commits/2c10c4cd560c8145f983e9ca90e22584ef26010e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-data/compare/2026.12.8...2026.12.14

Changelog: https://github.com/SukramJ/openccu-data/blob/2026.12.14/changelog.md
---
 pkgs/development/python-modules/openccu-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-data/default.nix b/pkgs/development/python-modules/openccu-data/default.nix
index 6aac89a97e94..397f70282dca 100644
--- a/pkgs/development/python-modules/openccu-data/default.nix
+++ b/pkgs/development/python-modules/openccu-data/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-data";
-  version = "2026.12.8";
+  version = "2026.12.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-data";
     tag = finalAttrs.version;
-    hash = "sha256-LtPHc0vjP+abGw/1MUSb+uDkVEb07RZfymJifQ7J65s=";
+    hash = "sha256-OnZ5OFqv6acv3CdECcadwxZm4je3pl6MPq6B4zH3c0k=";
   };
 
   build-system = [ setuptools ];

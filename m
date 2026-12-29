From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weatherflow4py: 1.5.15 -> 1.5.16
Date: Tue, 29 Dec 2026 21:47:05 +0000
Message-ID: <609144.patch.7f32e5e68336@nixpkgs.nixlore.dev>
In-Reply-To: <609144@nixpkgs.nixlore.dev>
References: <609144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609144/commits/7f32e5e6833660292ded4b7ff53356c426ed0b06
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeeftor/weatherflow4py/compare/v1.5.15...v1.5.16

Changelog: https://github.com/jeeftor/weatherflow4py/releases/tag/v1.5.16
---
 pkgs/development/python-modules/weatherflow4py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weatherflow4py/default.nix b/pkgs/development/python-modules/weatherflow4py/default.nix
index d12ff59e5d60..6af55e837ebe 100644
--- a/pkgs/development/python-modules/weatherflow4py/default.nix
+++ b/pkgs/development/python-modules/weatherflow4py/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "weatherflow4py";
-  version = "1.5.15";
+  version = "1.5.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeeftor";
     repo = "weatherflow4py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-77NImd4lrHcySEBHI+yBMwuOr043IRpJEUGTanso9vE=";
+    hash = "sha256-bwxZ4g1gOnYi2QbNPQGtdJwL1jBlCilLdEvCsTzN6NY=";
   };
 
   build-system = [ hatchling ];

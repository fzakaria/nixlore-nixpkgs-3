From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weatherflow4py: 1.5.12 -> 1.5.15
Date: Thu, 17 Dec 2026 07:30:50 +0000
Message-ID: <603543.patch.23a8bebf822c@nixpkgs.nixlore.dev>
In-Reply-To: <603543@nixpkgs.nixlore.dev>
References: <603543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603543/commits/23a8bebf822c7b556fa359391c39172ebe509f53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeeftor/weatherflow4py/compare/v1.5.12...v1.5.15

Changelog: https://github.com/jeeftor/weatherflow4py/releases/tag/v1.5.15
---
 pkgs/development/python-modules/weatherflow4py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weatherflow4py/default.nix b/pkgs/development/python-modules/weatherflow4py/default.nix
index 6ba152ceeaf9..d12ff59e5d60 100644
--- a/pkgs/development/python-modules/weatherflow4py/default.nix
+++ b/pkgs/development/python-modules/weatherflow4py/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "weatherflow4py";
-  version = "1.5.12";
+  version = "1.5.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeeftor";
     repo = "weatherflow4py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lMGJu2rkguwKFIkCDyiTzJscor5A3okFUwzN/T+uTcs=";
+    hash = "sha256-77NImd4lrHcySEBHI+yBMwuOr043IRpJEUGTanso9vE=";
   };
 
   build-system = [ hatchling ];

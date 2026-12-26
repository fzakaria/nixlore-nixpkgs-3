From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyenphase: 6.1.0 -> 6.1.1
Date: Sat, 26 Dec 2026 13:44:13 +0000
Message-ID: <607643.patch.7b5da238ad0a@nixpkgs.nixlore.dev>
In-Reply-To: <607643@nixpkgs.nixlore.dev>
References: <607643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607643/commits/7b5da238ad0a56bc182796d58489d7690ef65a1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyenphase/pyenphase/compare/v6.1.0...v6.1.1

Changelog: https://github.com/pyenphase/pyenphase/blob/v6.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/pyenphase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyenphase/default.nix b/pkgs/development/python-modules/pyenphase/default.nix
index 28a71ff6b2c9..46be6239bc38 100644
--- a/pkgs/development/python-modules/pyenphase/default.nix
+++ b/pkgs/development/python-modules/pyenphase/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyenphase";
-  version = "6.1.0";
+  version = "6.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyenphase";
     repo = "pyenphase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q4jlwYbiLPDnyZRYMwgf3i64zYTWVi6Nv/n4W6fWzMA=";
+    hash = "sha256-NCTQCcr6T5fhXUZXdYVS8EGmDtoUfufu4WKJQZ28wHI=";
   };
 
   pythonRelaxDeps = [ "tenacity" ];

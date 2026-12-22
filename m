From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] python3Packages.fenics-basix: 0.11.0 -> 0.12.0
Date: Tue, 22 Dec 2026 14:24:16 +0000
Message-ID: <605994.patch.d21ae1909842@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/d21ae19098424e28597dc12b0ff72103938a639f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142416.vcVWLpY0uNA-sCJG6vqRrtJfmgrglKApcxLCOlRfsHQ@z>

Diff: https://github.com/FEniCS/basix/compare/v0.11.0...v0.12.0
Changelog: https://github.com/FEniCS/basix/releases/tag/v0.12.0
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/development/python-modules/fenics-basix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-basix/default.nix b/pkgs/development/python-modules/fenics-basix/default.nix
index a3c8265abcf0..c4249fb7c782 100644
--- a/pkgs/development/python-modules/fenics-basix/default.nix
+++ b/pkgs/development/python-modules/fenics-basix/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-basix";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "basix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MBrK7O3iQ0XFONebbAFXBom9i985EyTAXrOlSMiIpk8=";
+    hash = "sha256-Fu3XyoUllNIhI1ppgWgtyAk1k3JHYfxYOryjs9Xg6eg=";
   };
 
   dontUseCmakeConfigure = true;

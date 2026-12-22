From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] python3Packages.firedrake-fiat: 2026.4.0 -> 2026.10.1
Date: Tue, 22 Dec 2026 14:24:28 +0000
Message-ID: <605994.patch.a48a733df440@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/a48a733df44052e8e249e80e50b1c803bff4dad2
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142428.e-706YF1LYRsPT8_Jci3Ypw5exGuvH3I_Cq0jNToouA@z>

Diff: https://github.com/firedrakeproject/fiat/compare/2026.4.0...2026.10.1
Changelog: https://github.com/firedrakeproject/fiat/releases/tag/2026.10.1
Assisted-by: Antigravity (Gemini 4 Neon)
Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 pkgs/development/python-modules/firedrake-fiat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
index f49f8551eb61..1286c69c1deb 100644
--- a/pkgs/development/python-modules/firedrake-fiat/default.nix
+++ b/pkgs/development/python-modules/firedrake-fiat/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "firedrake-fiat";
-  version = "2026.4.0";
+  version = "2026.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "fiat";
     tag = finalAttrs.version;
-    hash = "sha256-aO4iFDwt9l5+s+96kjxja92OWnJb64OBpYXu6oxk51c=";
+    hash = "sha256-TChXhX3Zr+n5zX74fkkwWzcbrdfQdkShvoJhwUyrfN0=";
   };
 
   postPatch =

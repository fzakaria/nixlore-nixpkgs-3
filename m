From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] python3Packages.pyadjoint-ad: 2026.9.0 -> 2026.10.0
Date: Tue, 22 Dec 2026 14:24:21 +0000
Message-ID: <605994.patch.5f65034e6d2b@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/5f65034e6d2b1ae11cdbb067d63c9be89022e359
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142421.62kPmKuocllw4bgALdF8gIBqV9NCCThkVBdMKQ7eFXQ@z>

Diff: https://github.com/dolfin-adjoint/pyadjoint/compare/2026.9.0...2026.10.0
Changelog: https://github.com/dolfin-adjoint/pyadjoint/releases/tag/2026.10.0
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/development/python-modules/pyadjoint-ad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyadjoint-ad/default.nix b/pkgs/development/python-modules/pyadjoint-ad/default.nix
index 5f5d369c40ec..5605289dbca9 100644
--- a/pkgs/development/python-modules/pyadjoint-ad/default.nix
+++ b/pkgs/development/python-modules/pyadjoint-ad/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyadjoint-ad";
-  version = "2026.9.0";
+  version = "2026.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dolfin-adjoint";
     repo = "pyadjoint";
     tag = finalAttrs.version;
-    hash = "sha256-1tJ4iWjtd26UU4mMeAeYqytRddTay0pB/KJ6RfvlXd0=";
+    hash = "sha256-YaIT4IN/gxoCY54NQ9WDJvFhG4D7CKl+CObRotGJ1nE=";
   };
 
   build-system = [

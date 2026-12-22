From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] python3Packages.fenics-ufl: 2026.1.0 -> 2026.3.0
Date: Tue, 22 Dec 2026 14:24:15 +0000
Message-ID: <605994.patch.bbe8a72ad88b@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/bbe8a72ad88bae62abc1eb5ce92f74a7f4958d6d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142415.bxzzGGqdPzeqj43AiP7oIuNxaHewiscPgus0GZ2iXrs@z>

Diff: https://github.com/FEniCS/ufl/compare/2026.1.0...2026.3.0
Changelog: https://github.com/FEniCS/ufl/releases/tag/2026.3.0
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/development/python-modules/fenics-ufl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-ufl/default.nix b/pkgs/development/python-modules/fenics-ufl/default.nix
index 53cd87f976ce..272d46d3e2e8 100644
--- a/pkgs/development/python-modules/fenics-ufl/default.nix
+++ b/pkgs/development/python-modules/fenics-ufl/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-ufl";
-  version = "2026.1.0";
+  version = "2026.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "ufl";
     tag = finalAttrs.version;
-    hash = "sha256-FwU9QmkyYuUfxt4v8sHFv+YNHldx1g0e/TDezijTUb4=";
+    hash = "sha256-mqoeVE9CP3P3K+m7c238LL7lY4pFx9Ap0mKyF9YI97A=";
   };
 
   build-system = [

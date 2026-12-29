From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiopulse: 0.6.0 -> 0.7.0
Date: Tue, 29 Dec 2026 22:07:44 +0000
Message-ID: <609162.patch.91bb45fe01c2@nixpkgs.nixlore.dev>
In-Reply-To: <609162@nixpkgs.nixlore.dev>
References: <609162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609162/commits/91bb45fe01c23da7b680ae816c1f1778ec479c7a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/atmurray/aiopulse/releases/tag/0.7.0
---
 pkgs/development/python-modules/aiopulse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopulse/default.nix b/pkgs/development/python-modules/aiopulse/default.nix
index 0d7bd6376bd0..6feb20553cc2 100644
--- a/pkgs/development/python-modules/aiopulse/default.nix
+++ b/pkgs/development/python-modules/aiopulse/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiopulse";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-sFgPMpQqND16c2imrvqP5DMvKZPFuurLAVSGWm2b+z4=";
+    hash = "sha256-vJ2zZ5puV/sdyvGg226X+Dfo/AuLxT5+XnFYUx3bZ+k=";
   };
 
   build-system = [ hatchling ];

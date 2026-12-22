From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] python3Packages.firedrake-fiat: 2026.4.0 -> 2026.10.1
Date: Tue, 22 Dec 2026 14:24:24 +0000
Message-ID: <605994.patch.7ce9c582f859@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/7ce9c582f859c6d6df599d0d7caf17bf6188f49c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142424.FmsaqWvV1GhtRDbPCOR9BoDigzxMX29rtVgaQHOvogg@z>

Diff: https://github.com/firedrakeproject/fiat/compare/2026.4.0...2026.10.1
Changelog: https://github.com/firedrakeproject/fiat/releases/tag/2026.10.1
Assisted-by: Antigravity (Gemini 4 Neon)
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

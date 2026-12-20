From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-sbom: 0.6.0 -> 0.7.1
Date: Sun, 20 Dec 2026 03:57:57 +0000
Message-ID: <604927.patch.cdb37aca9e9e@nixpkgs.nixlore.dev>
In-Reply-To: <604927@nixpkgs.nixlore.dev>
References: <604927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604927/commits/cdb37aca9e9ec196ddcb11aa6b83813f88cea87a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/python-sbom/compare/0.6.0...0.7.1

Changelog: https://github.com/tox-dev/python-sbom/blob/refs/tags/0.7.1/docs/changelog.rst
---
 pkgs/development/python-modules/python-sbom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sbom/default.nix b/pkgs/development/python-modules/python-sbom/default.nix
index 91d69406c173..23729f86af10 100644
--- a/pkgs/development/python-modules/python-sbom/default.nix
+++ b/pkgs/development/python-modules/python-sbom/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-sbom";
-  version = "0.6.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "python-sbom";
     tag = finalAttrs.version;
-    hash = "sha256-w/ICGLbhNnLTKeImwalPAZmBa6AtX0ZR13aExOjNFWI=";
+    hash = "sha256-O9d9cxExp9Y7TT1cdKZR/z0il+R3JddPXeQZjAwREZA=";
   };
 
   postPatch = ''

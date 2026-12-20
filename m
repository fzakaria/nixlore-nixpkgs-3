From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nibe: 2.26.0 -> 2.27.0
Date: Sun, 20 Dec 2026 08:56:04 +0000
Message-ID: <604987.patch.9b90fe0c611d@nixpkgs.nixlore.dev>
In-Reply-To: <604987@nixpkgs.nixlore.dev>
References: <604987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604987/commits/9b90fe0c611ded6c41220c7f0bbf5b78b5a06418
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nibe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nibe/default.nix b/pkgs/development/python-modules/nibe/default.nix
index 72dee0598b46..d2b813da5bbf 100644
--- a/pkgs/development/python-modules/nibe/default.nix
+++ b/pkgs/development/python-modules/nibe/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nibe";
-  version = "2.26.0";
+  version = "2.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yozik04";
     repo = "nibe";
     tag = finalAttrs.version;
-    hash = "sha256-wsGkpMSiC8sibmHPkg++YUEOnkObhEOeGkJgyaHyZ9M=";
+    hash = "sha256-l6yYj28uYJc88l+TygCEAzixB1srgCktbfzLS3OsvOc=";
   };
 
   build-system = [ setuptools ];

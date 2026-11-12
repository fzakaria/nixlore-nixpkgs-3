From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rebulk: 6.0.1 -> 6.1.0
Date: Thu, 12 Nov 2026 07:17:26 +0000
Message-ID: <587054.patch.1c68b63bcba8@nixpkgs.nixlore.dev>
In-Reply-To: <587054@nixpkgs.nixlore.dev>
References: <587054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587054/commits/1c68b63bcba825436af289d07bc60ea4038502d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rebulk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rebulk/default.nix b/pkgs/development/python-modules/rebulk/default.nix
index 9bb070eda827..690fc51803b5 100644
--- a/pkgs/development/python-modules/rebulk/default.nix
+++ b/pkgs/development/python-modules/rebulk/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rebulk";
-  version = "6.0.1";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-1t8MjIluFgCHxpgfN3DtUT7Jc6n0BmueSwYU6wi6DOE=";
+    hash = "sha256-QkfGKH5eGmDJD1kUmT5GF3WT2euwNquZmP+9+tTLQR4=";
   };
 
   postPatch = ''

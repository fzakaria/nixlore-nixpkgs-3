From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-mosaic: 0.8.2 -> 0.8.3
Date: Tue, 15 Dec 2026 21:24:33 +0000
Message-ID: <602960.patch.b571ca5d18e2@nixpkgs.nixlore.dev>
In-Reply-To: <602960@nixpkgs.nixlore.dev>
References: <602960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602960/commits/b571ca5d18e2eb21b4e2311fa9d3acc9dcfa578c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-mosaic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/swh-mosaic/default.nix b/pkgs/development/python-modules/swh-mosaic/default.nix
index fb309bbabc9b..b0b63424c57a 100644
--- a/pkgs/development/python-modules/swh-mosaic/default.nix
+++ b/pkgs/development/python-modules/swh-mosaic/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-mosaic";
-  version = "0.8.2";
+  version = "0.8.3";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -27,12 +27,12 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-mosaic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t4awnyUSwsmPR7o22oaFmV1RF8AaxqiZWc1p1PEqmdM=";
+    hash = "sha256-bj12eJ46YwPoyrUIyX6JkjBE0QeL/q+eRN7KERDAatY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ZdTSPOsq2V7B2jMVjqaSKxWt98HhCuVgKakjdImdtn4=";
+    hash = "sha256-Rc9TLY6f/Io+VlnTWnWVnsphneyv3diSIKjEKBYcm2s=";
   };
 
   build-system = [

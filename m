From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.e3dc-ess-modbus: 0.3.0 -> 0.4.0
Date: Thu, 31 Dec 2026 01:21:24 +0000
Message-ID: <609669.patch.705abfab6514@nixpkgs.nixlore.dev>
In-Reply-To: <609669@nixpkgs.nixlore.dev>
References: <609669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609669/commits/705abfab6514577956ea9c45475b0889fe4e3f16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/e3dc-ess-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/e3dc-ess-modbus/default.nix b/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
index cc87f1cf9590..f26fe9b35c93 100644
--- a/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
+++ b/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "e3dc-ess-modbus";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AlCalzone";
     repo = "e3dc-ess-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-ORmS9bx4L1hG8vyu+UhiFBZW+YKkbJsR97LY1L0q28s=";
+    hash = "sha256-OfuZF8C0YH4D/6TMBeFjjyse5fLQipGa6yYLjWuZ2Dg=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];

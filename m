From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-pytz: 2026.6.0.20261206 -> 2026.6.0.20261217
Date: Mon, 21 Dec 2026 01:20:04 +0000
Message-ID: <605298.patch.49a96218a568@nixpkgs.nixlore.dev>
In-Reply-To: <605298@nixpkgs.nixlore.dev>
References: <605298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605298/commits/49a96218a56803413e14c0a832956b08314763e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-pytz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-pytz/default.nix b/pkgs/development/python-modules/types-pytz/default.nix
index c48ba6a3d3a4..51a4f6376866 100644
--- a/pkgs/development/python-modules/types-pytz/default.nix
+++ b/pkgs/development/python-modules/types-pytz/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-pytz";
-  version = "2026.6.0.20261206";
+  version = "2026.6.0.20261217";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_pytz";
     inherit (finalAttrs) version;
-    hash = "sha256-D0MVAchL/dg4FCRuDkmcYlRbIDK5Xlj9vGDCXI4G61k=";
+    hash = "sha256-Ca4vOUjMZfbVIYR0Qd9FXk6qqj/LVrfH6FilPxnDAvE=";
   };
 
   build-system = [ setuptools ];

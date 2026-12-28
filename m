From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-sas20181203: 12.2.0 -> 12.3.4
Date: Mon, 28 Dec 2026 06:10:23 +0000
Message-ID: <608361.patch.95a2a4b5cc52@nixpkgs.nixlore.dev>
In-Reply-To: <608361@nixpkgs.nixlore.dev>
References: <608361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608361/commits/95a2a4b5cc5294a5b71687618aaa03169169220f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index 4f12034a3621..29b8d21a1153 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "12.2.0";
+  version = "12.3.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-vIqcFeiYNVgE5cKP6RjarNhE7H0e5yOuCqdUlFGs0wA=";
+    hash = "sha256-STs3ofrdHsrhJx10CqfYhTQnmJtHyd73o1pkUNif4/g=";
   };
 
   build-system = [ setuptools ];

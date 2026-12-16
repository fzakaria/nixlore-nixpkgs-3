From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-sls20201230: 5.15.1 -> 5.16.1
Date: Wed, 16 Dec 2026 07:12:59 +0000
Message-ID: <603091.patch.72eb720dad9d@nixpkgs.nixlore.dev>
In-Reply-To: <603091@nixpkgs.nixlore.dev>
References: <603091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603091/commits/72eb720dad9dbee72d262bddb38c1254f8f91c5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sls20201230/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix b/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix
index a9cb45c3627e..50467f67127a 100644
--- a/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sls20201230";
-  version = "5.15.1";
+  version = "5.16.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_sls20201230";
     inherit (finalAttrs) version;
-    hash = "sha256-1uX0IGR+DmrTIieMUXxIkcZPpscl42K0m45xTHavWWU=";
+    hash = "sha256-hf/Wv+hBgaZWChI7IfD3e+uNKetfaodOhlTN6TI3oVg=";
   };
 
   build-system = [ setuptools ];

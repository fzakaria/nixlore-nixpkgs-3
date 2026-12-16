From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-vpc20160428: 7.5.0 -> 7.5.1
Date: Wed, 16 Dec 2026 06:41:48 +0000
Message-ID: <603083.patch.3f4b928fc19a@nixpkgs.nixlore.dev>
In-Reply-To: <603083@nixpkgs.nixlore.dev>
References: <603083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603083/commits/3f4b928fc19a83dd5d61dc8acc050dd9b3922672
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-vpc20160428/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
index ac81672013a7..a9e5bc006380 100644
--- a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-vpc20160428";
-  version = "7.5.0";
+  version = "7.5.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_vpc20160428";
     inherit (finalAttrs) version;
-    hash = "sha256-ELs13PoWEXvGUQ1d05LgjKEKFaTj/+pBNNmVuyW4ESw=";
+    hash = "sha256-ZlEfEiHIAjCzq1r/CA1w2THZreP4dvMP4LkOwsg5NDk=";
   };
 
   build-system = [ setuptools ];

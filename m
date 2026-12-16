From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-gateway-oss-util: 0.0.14 -> 0.0.15
Date: Wed, 16 Dec 2026 06:53:58 +0000
Message-ID: <603085.patch.7d6b1609c019@nixpkgs.nixlore.dev>
In-Reply-To: <603085@nixpkgs.nixlore.dev>
References: <603085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603085/commits/7d6b1609c019f348a2f3cb299325d82949c9b694
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-oss-util/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-oss-util/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-oss-util/default.nix
index 6ec970a2d0d3..06b3590f8bc5 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-oss-util/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-oss-util/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-gateway-oss-util";
-  version = "0.0.14";
+  version = "0.0.15";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_gateway_oss_util";
     inherit (finalAttrs) version;
-    hash = "sha256-OHOjPeo3RKaFvnctxK00XmlGZSMVU5kozIY3S3vfy50=";
+    hash = "sha256-RDKP47xmi0uud8d3Lm80SxMs8ZiOrMGIP9UuX7iZKuI=";
   };
 
   build-system = [ setuptools ];

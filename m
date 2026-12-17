From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.alibabacloud-gateway-oss: 0.0.31 -> 0.0.32
Date: Thu, 17 Dec 2026 08:16:03 +0000
Message-ID: <603568.patch.162454925341@nixpkgs.nixlore.dev>
In-Reply-To: <603568@nixpkgs.nixlore.dev>
References: <603568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603568/commits/162454925341e154940e71614863eb8ba2214ebf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-oss/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
index 7b51367d8c78..118e33ea53c1 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
@@ -20,13 +20,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-gateway-oss";
-  version = "0.0.31";
+  version = "0.0.32";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_gateway_oss";
     inherit (finalAttrs) version;
-    hash = "sha256-XngDNgRCL+8yTE22C7BabrMDQza4x4ktjmDgRijKm5Q=";
+    hash = "sha256-z6V4fAwFkHFZN/UCHyYy6z16N6mu0D5bvfw/3WD5JXs=";
   };
 
   build-system = [ setuptools ];

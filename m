From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.alibabacloud-vpc20160428: 7.5.0 -> 7.6.0
Date: Thu, 17 Dec 2026 08:16:09 +0000
Message-ID: <603568.patch.fac8b28b3f6c@nixpkgs.nixlore.dev>
In-Reply-To: <603568@nixpkgs.nixlore.dev>
References: <603568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603568/commits/fac8b28b3f6cb179d39887083d868dd2eed0c1a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-vpc20160428/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
index ac81672013a7..f684b63fb665 100644
--- a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-vpc20160428";
-  version = "7.5.0";
+  version = "7.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_vpc20160428";
     inherit (finalAttrs) version;
-    hash = "sha256-ELs13PoWEXvGUQ1d05LgjKEKFaTj/+pBNNmVuyW4ESw=";
+    hash = "sha256-fYahc/GaQZkq1fywm9nC3026NJNTQiJCHo6RKSJWgo8=";
   };
 
   build-system = [ setuptools ];

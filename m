From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.alibabacloud-rds20140815: 16.3.0 -> 16.4.3
Date: Thu, 17 Dec 2026 08:16:06 +0000
Message-ID: <603568.patch.46eeda39ad5e@nixpkgs.nixlore.dev>
In-Reply-To: <603568@nixpkgs.nixlore.dev>
References: <603568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603568/commits/46eeda39ad5ebbaf242486fa67f2664167b34c36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-rds20140815/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
index 0bd2b0ffc5a1..5440a832a69e 100644
--- a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-rds20140815";
-  version = "16.3.0";
+  version = "16.4.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_rds20140815";
     inherit (finalAttrs) version;
-    hash = "sha256-wa3qRa1/sBUJwMgBmUWB/xK+x5OCxbuDyVnv9NPJ/H8=";
+    hash = "sha256-c9gKj79dCLiSFBiX7hqngDzdVknQNJoUFx6Y8KRSVeA=";
   };
 
   build-system = [ setuptools ];

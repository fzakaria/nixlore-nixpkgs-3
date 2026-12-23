From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xsdata-pydantic: 24.5 -> 26.12
Date: Wed, 23 Dec 2026 09:39:28 +0000
Message-ID: <606329.patch.06755b9655aa@nixpkgs.nixlore.dev>
In-Reply-To: <606329@nixpkgs.nixlore.dev>
References: <606329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606329/commits/06755b9655aaf52ba6a5492553410837e5381895
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xsdata-pydantic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xsdata-pydantic/default.nix b/pkgs/development/python-modules/xsdata-pydantic/default.nix
index 77fba93cf6fa..e7e032934038 100644
--- a/pkgs/development/python-modules/xsdata-pydantic/default.nix
+++ b/pkgs/development/python-modules/xsdata-pydantic/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xsdata-pydantic";
-  version = "24.5";
+  version = "26.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tefra";
     repo = "xsdata-pydantic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ExgAXQRNfGQRSZdMuWc8ldJPqz+3c4Imgu75KXLXHNk=";
+    hash = "sha256-8O1q2wm1X+x0Bt8bYjEPu93IslYgo7LWsk+CBlQSZpk=";
   };
 
   build-system = [ setuptools ];

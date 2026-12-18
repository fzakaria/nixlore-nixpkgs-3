From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xsdata-pydantic: 24.5 -> 26.12
Date: Fri, 18 Dec 2026 08:48:35 +0000
Message-ID: <604103.patch.6b9f6ba57262@nixpkgs.nixlore.dev>
In-Reply-To: <604103@nixpkgs.nixlore.dev>
References: <604103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604103/commits/6b9f6ba572621c02e499ff4f9c3c2e4527a44e32
X-GitHub-Login: r-ryantm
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

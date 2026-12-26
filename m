From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lastversion: 3.6.19 -> 3.6.21
Date: Sat, 26 Dec 2026 19:48:59 +0000
Message-ID: <607738.patch.3d60406526d7@nixpkgs.nixlore.dev>
In-Reply-To: <607738@nixpkgs.nixlore.dev>
References: <607738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607738/commits/3d60406526d787139b23c46d66c2ffe099679eed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lastversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
index a1974ecfbdeb..5bbe59d089e6 100644
--- a/pkgs/development/python-modules/lastversion/default.nix
+++ b/pkgs/development/python-modules/lastversion/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "lastversion";
-  version = "3.6.19";
+  version = "3.6.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dvershinin";
     repo = "lastversion";
     tag = "v${version}";
-    hash = "sha256-yANRwqrD9GVTBvvgj5i9VTmUOubQvMFVHF3s/Oci64A=";
+    hash = "sha256-pl5GERDWzwfYc8KVv0nxYdoSsNRPzvbYFXACnNFlyCY=";
   };
 
   build-system = [ setuptools ];

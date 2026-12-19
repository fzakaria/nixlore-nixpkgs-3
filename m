From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.myuplink: 0.8.0 -> 0.9.0
Date: Sat, 19 Dec 2026 09:40:12 +0000
Message-ID: <604580.patch.f21337963d04@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/f21337963d047e1d1f7013bd10722ab3b4a0c008
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myuplink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/myuplink/default.nix b/pkgs/development/python-modules/myuplink/default.nix
index a872f85b39f2..32e3cf156a6a 100644
--- a/pkgs/development/python-modules/myuplink/default.nix
+++ b/pkgs/development/python-modules/myuplink/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "myuplink";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pajzo";
     repo = "myuplink";
     tag = finalAttrs.version;
-    hash = "sha256-/9gKaNvb8U15hGo1sar13dnJOgxQ2/Zd+uMcQnG2uC8=";
+    hash = "sha256-xt7PxYA07PK3Gk5ylVilesZUI5j5pue36ttA8qD43fY=";
   };
 
   postPatch = ''

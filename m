From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.xsdata: 26.11.1 -> 26.12
Date: Sat, 21 Nov 2026 12:33:00 +0000
Message-ID: <591265.patch.f6159814c7c6@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/f6159814c7c6ac9af92ea73c36fca85426d32536
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xsdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xsdata/default.nix b/pkgs/development/python-modules/xsdata/default.nix
index 6537a5cc67f6..1cbf98735e71 100644
--- a/pkgs/development/python-modules/xsdata/default.nix
+++ b/pkgs/development/python-modules/xsdata/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xsdata";
-  version = "26.11.1";
+  version = "26.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tefra";
     repo = "xsdata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YkVh2/KiqL/fjYO/GZDQzO786Pgs9yFaij8b8VPlebQ=";
+    hash = "sha256-KWqlop+rWp2wZMOSf7+ojcT7rwuMPYzeVDXFD6DhKDo=";
   };
 
   patches = [

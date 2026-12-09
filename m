From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.guidata: 3.17.3 -> 3.17.4
Date: Wed, 09 Dec 2026 05:18:32 +0000
Message-ID: <599695.patch.8f637fbb0fe6@nixpkgs.nixlore.dev>
In-Reply-To: <599695@nixpkgs.nixlore.dev>
References: <599695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599695/commits/8f637fbb0fe62bb0c6b9b9a27bce07e82b7ae868
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/guidata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
index 65d87fbf147b..4ab7e160bd56 100644
--- a/pkgs/development/python-modules/guidata/default.nix
+++ b/pkgs/development/python-modules/guidata/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "guidata";
-  version = "3.17.3";
+  version = "3.17.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PlotPyStack";
     repo = "guidata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hvP+FFTgoN3NIPvHD2EMC+2kRSJqulgE8LZMzjDlSm4=";
+    hash = "sha256-aM1S17yaFyGmkwpHREpsrNxrOGnvbfOU7ciYWvCFY3Y=";
   };
 
   build-system = [

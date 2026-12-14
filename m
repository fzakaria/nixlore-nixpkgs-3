From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.guidata: 3.17.3 -> 3.17.4
Date: Mon, 14 Dec 2026 17:27:46 +0000
Message-ID: <602403.patch.9d41e98e73aa@nixpkgs.nixlore.dev>
In-Reply-To: <602403@nixpkgs.nixlore.dev>
References: <602403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602403/commits/9d41e98e73aa5404f47de39bfae72528fd9ca00c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 5a6db5d2f20b470df186f5176986e6afe3e9f851)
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

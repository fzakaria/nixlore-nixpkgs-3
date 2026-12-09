From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.datalab-platform: 1.4.2 -> 1.4.3
Date: Wed, 09 Dec 2026 05:18:31 +0000
Message-ID: <599695.patch.c0c9d9245335@nixpkgs.nixlore.dev>
In-Reply-To: <599695@nixpkgs.nixlore.dev>
References: <599695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599695/commits/c0c9d92453351b5235d2bbcab915cc63ab229987
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209051831.2HwDu8Y_nm53P6CRdJZmWcm_seoYIPmCKbV14r-q3tI@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/datalab-platform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
index 20bf579932af..e39fbaa2b43e 100644
--- a/pkgs/development/python-modules/datalab-platform/default.nix
+++ b/pkgs/development/python-modules/datalab-platform/default.nix
@@ -64,14 +64,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalab-platform";
-  version = "1.4.2";
+  version = "1.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataLab-Platform";
     repo = "DataLab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xkTQDjw4Drzk0YLmabQrzrvihy+/MmVlv+Ha3ufshq8=";
+    hash = "sha256-VzNo5eFo6iVX/UhAB8c27Esw45tnTOAdELzAl3ZsgAs=";
   };
 
   nativeBuildInputs = [

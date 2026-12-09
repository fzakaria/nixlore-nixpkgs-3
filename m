From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.sigimax: 1.1.2 -> 1.1.3
Date: Wed, 09 Dec 2026 05:18:30 +0000
Message-ID: <599695.patch.75b461d037b8@nixpkgs.nixlore.dev>
In-Reply-To: <599695@nixpkgs.nixlore.dev>
References: <599695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599695/commits/75b461d037b8d2ec5102e6a5a31456a92c49a4d8
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209051830._zq2ThgwU6uJcKNiwtOw66At8oHDyc6UAvECRrBOHW0@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/sigimax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigimax/default.nix b/pkgs/development/python-modules/sigimax/default.nix
index 8ec78700f13d..1413f0401008 100644
--- a/pkgs/development/python-modules/sigimax/default.nix
+++ b/pkgs/development/python-modules/sigimax/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sigimax";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataLab-Platform";
     repo = "SigimaX";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xmnHPlXoOw58TD9IRJOfAO9V+Q26Ei4GC3zuBTln2uo=";
+    hash = "sha256-TZs1fPYYqdATPrlwQq0FHhXLIh5Kw2zTplm04F8+BaI=";
   };
 
   build-system = [

From: "Jost Novljan" <jost.novljan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromedriver: 2.21 -> 2.25
Date: Fri, 09 Dec 2016 11:11:43 +0000
Message-ID: <21018.patch.53b557564020@nixpkgs.nixlore.dev>
In-Reply-To: <21018@nixpkgs.nixlore.dev>
References: <21018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21018/commits/53b5575640200a9ba716551dd5e4b879df1b06c5
X-GitHub-Login: josthkko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/selenium/chromedriver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/selenium/chromedriver/default.nix b/pkgs/development/tools/selenium/chromedriver/default.nix
index 6a10f73cfe4f..488fefe62c41 100644
--- a/pkgs/development/tools/selenium/chromedriver/default.nix
+++ b/pkgs/development/tools/selenium/chromedriver/default.nix
@@ -8,12 +8,12 @@ assert stdenv.system == "x86_64-linux";
 
 stdenv.mkDerivation rec {
   product = "chromedriver_linux64";
-  name = "${product}-2.21";
-  version = "2.21";
+  name = "${product}-2.25";
+  version = "2.25";
 
   src = fetchurl {
     url = "http://chromedriver.storage.googleapis.com/${version}/${product}.zip";
-    sha256 = "1fhwvqjwqkfm18icacvk0312ii8hf1p03icd3isfcxp7j69qf2wg";
+    sha256 = "0z6c3q73pi83iidq3n85sxhc9yikkf9rf22hnn8manrhfsg784fh";
   };
 
   buildInputs = [ unzip makeWrapper ];

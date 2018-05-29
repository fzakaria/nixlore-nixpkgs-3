From: "patternspandemic" <patternspandemic@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponyc: 0.21.3 -> 0.22.2
Date: Tue, 29 May 2018 23:44:49 +0000
Message-ID: <41234.patch.2ce39aaf265b@nixpkgs.nixlore.dev>
In-Reply-To: <41234@nixpkgs.nixlore.dev>
References: <41234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41234/commits/2ce39aaf265bd69eec75da3f8cadaf6438e44921
X-GitHub-Login: patternspandemic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ponyc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index 28f12b8ba370..998d7cd90dee 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation ( rec {
   name = "ponyc-${version}";
-  version = "0.21.3";
+  version = "0.22.2";
 
   src = fetchFromGitHub {
     owner = "ponylang";
     repo = "ponyc";
     rev = version;
-    sha256 = "0cdp6wbpirl3jnlqkm0hbxyz67v00nwhi4hvk4sq2g74f36j2bnm";
+    sha256 = "1sw038mci4174zn8n3b4p511bdwjb3hwrv5gyzbv477nna1y9lvn";
   };
 
   buildInputs = [ llvm makeWrapper which ];

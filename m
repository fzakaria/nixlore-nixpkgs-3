From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: 2.4.0 -> 2.4.1
Date: Sat, 02 Jan 2027 02:33:58 +0000
Message-ID: <610399.patch.e13e75106183@nixpkgs.nixlore.dev>
In-Reply-To: <610399@nixpkgs.nixlore.dev>
References: <610399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610399/commits/e13e75106183dd2725eb710f87983dd3850b8743
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102023358.3yx4QfudxelxT1fEX5aMKmPXb7NkqLwTrzGijjAFIMg@z>

---
 pkgs/by-name/ph/phpstan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index c6ebf7e982e9..14853f63d409 100644
--- a/pkgs/by-name/ph/phpstan/package.nix
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phpstan";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "phpstan";
     repo = "phpstan";
     tag = finalAttrs.version;
-    hash = "sha256-MRISqcvv5/dG24lDMUd/9NiCsb68MFIACi40u8uwjaM=";
+    hash = "sha256-iqFBE2Kktb2P4EjnobRcme9iJwBDzTry9oq03k05iaw=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "phpstan";
       repo = "turbo-ext";
       tag = finalAttrs.version;
-      hash = "sha256-/Y8C2fvUXkwiFTNgnVwKeoduJYgaLtAgn9E+eW8j+Qc=";
+      hash = "sha256-elXcCY3Q0z2qJz48dm4ZPD1pdYmbbFDFVbsUgin3kPQ=";
     };
 
     turbo = php.buildPecl {

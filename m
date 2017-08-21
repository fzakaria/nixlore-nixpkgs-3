From: "Divam" <dfordivam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Minor edits
Date: Mon, 21 Aug 2017 06:49:32 +0000
Message-ID: <28430.patch.61f2007dabc7@nixpkgs.nixlore.dev>
In-Reply-To: <28430@nixpkgs.nixlore.dev>
References: <28430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28430/commits/61f2007dabc7d7b8808fd60999da11bd6aa7da78
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openfst/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openfst/default.nix b/pkgs/development/libraries/openfst/default.nix
index e690f72708f7..690261438ab9 100644
--- a/pkgs/development/libraries/openfst/default.nix
+++ b/pkgs/development/libraries/openfst/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   pname = "openfst";
   version = "1.6.3";
 
-  src =fetchurl {
+  src = fetchurl {
     url = "http://www.openfst.org/twiki/pub/FST/FstDownload/${name}.tar.gz";
     sha256 = "5c28b6ccd017fc6ff94ebd0c73ed8ab37d48f563dab1c603856fb05bc9333d99";
   };
@@ -21,4 +21,5 @@ stdenv.mkDerivation rec {
     maintainers = [ stdenv.lib.maintainers.dfordivam ];
     platforms = stdenv.lib.platforms.linux;
   };
-}
\ No newline at end of file
+}
+

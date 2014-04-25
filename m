From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lvtk: Correct fetchurl sha256 checksum
Date: Fri, 25 Apr 2014 16:38:19 +0000
Message-ID: <2394.patch.317043802780@nixpkgs.nixlore.dev>
In-Reply-To: <2394@nixpkgs.nixlore.dev>
References: <2394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2394/commits/317043802780d8749e073b4636a16822d00ed7a6
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/lvtk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/audio/lvtk/default.nix b/pkgs/development/libraries/audio/lvtk/default.nix
index 0abe3f0376b9..f32e732aad0e 100644
--- a/pkgs/development/libraries/audio/lvtk/default.nix
+++ b/pkgs/development/libraries/audio/lvtk/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://lvtoolkit.org/code/browse/lvtk/snapshot/${name}.tar.gz";
-    sha256 = "161l4n3a2kar2r5mn3zz6dbj1p2s6361ainrka3s74518z7yf42w";
+    sha256 = "1dr3rq4ycds455m4qbfajvgg12gmvv11whk80wdsi40dr6i3g86w";
   };
 
   buildInputs = [ boost gtkmm lv2 pkgconfig python ];

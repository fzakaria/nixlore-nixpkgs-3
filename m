From: "lukasepple" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-x509: 0.4.0 -> 0.5.0
Date: Wed, 03 Feb 2016 14:49:12 +0000
Message-ID: <12802.patch.43a726cd201a@nixpkgs.nixlore.dev>
In-Reply-To: <12802@nixpkgs.nixlore.dev>
References: <12802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12802/commits/43a726cd201a9c2b732832cd0740b5e047fa99df
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/x509/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
index 6fdbbc346d92..0d9b657969d1 100644
--- a/pkgs/development/ocaml-modules/x509/default.nix
+++ b/pkgs/development/ocaml-modules/x509/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchzip, ocaml, findlib, asn1-combinators, nocrypto, ounit }:
 
-let version = "0.4.0"; in
+let version = "0.5.0"; in
 
 stdenv.mkDerivation {
   name = "ocaml-x509-${version}";
 
   src = fetchzip {
     url = "https://github.com/mirleft/ocaml-x509/archive/${version}.tar.gz";
-    sha256 = "0z4c19y625ipx2anpq25pzly1fdi3cklhk130kriybrczvmd2b29";
+    sha256 = "0i9618ph4i2yk5dvvhiqhm7wf3qmd6b795mxwff8jf856gb2gdyn";
   };
 
   buildInputs = [ ocaml findlib ounit ];

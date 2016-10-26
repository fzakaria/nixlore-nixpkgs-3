From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.sequence: 0.6 -> 0.8
Date: Wed, 26 Oct 2016 17:25:40 +0000
Message-ID: <19901.patch.29f3eaef7ad4@nixpkgs.nixlore.dev>
In-Reply-To: <19901@nixpkgs.nixlore.dev>
References: <19901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19901/commits/29f3eaef7ad4d2cd0ea3ae70e34d3f02ece3e50f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/sequence/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/sequence/default.nix b/pkgs/development/ocaml-modules/sequence/default.nix
index a87a13fd3960..ae973178d137 100644
--- a/pkgs/development/ocaml-modules/sequence/default.nix
+++ b/pkgs/development/ocaml-modules/sequence/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, ocaml, findlib, ocamlbuild, qtest, ounit }:
 
-let version = "0.6"; in
+let version = "0.8"; in
 
 stdenv.mkDerivation {
   name = "ocaml-sequence-${version}";
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
     owner = "c-cube";
     repo = "sequence";
     rev = "${version}";
-    sha256 = "0mky5qas3br2x4y14dzcky212z624ydqnx8mw8w00x0c1xjpafkb";
+    sha256 = "1y9nkz6g4plnbk1pcdbvs7f719r48zxrp3gsaxyq1vg98i9h8qr3";
   };
 
   buildInputs = [ ocaml findlib ocamlbuild qtest ounit ];

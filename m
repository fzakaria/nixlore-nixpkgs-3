From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] add version number to the name of the js_of_ocaml package
Date: Tue, 14 Oct 2014 11:21:05 +0000
Message-ID: <4517.patch.bb2a9941e52b@nixpkgs.nixlore.dev>
In-Reply-To: <4517@nixpkgs.nixlore.dev>
References: <4517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4517/commits/bb2a9941e52b97a1be5c52a106b2b84fa3d40254
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/js_of_ocaml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/default.nix b/pkgs/development/tools/ocaml/js_of_ocaml/default.nix
index 10f00c4e5427..4443d2d53408 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/default.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/default.nix
@@ -2,7 +2,7 @@
  cmdliner}:
 
 stdenv.mkDerivation {
-  name = "js_of_ocaml";
+  name = "js_of_ocaml-2.5";
   src = fetchurl {
     url = https://github.com/ocsigen/js_of_ocaml/archive/2.5.tar.gz;
     sha256 = "1prm08nf8szmd3p13ysb0yx1cy6lr671bnwsp25iny8hfbs39sjv";

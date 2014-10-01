From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update ocaml_oasis to 0.4.4
Date: Wed, 01 Oct 2014 12:52:10 +0000
Message-ID: <4351.patch.92fe3cb92c08@nixpkgs.nixlore.dev>
In-Reply-To: <4351@nixpkgs.nixlore.dev>
References: <4351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4351/commits/92fe3cb92c08b809a1bba37eb7bd14a4bc451ec5
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/oasis/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/oasis/default.nix b/pkgs/development/tools/ocaml/oasis/default.nix
index a5260b499c45..23730e8af86b 100644
--- a/pkgs/development/tools/ocaml/oasis/default.nix
+++ b/pkgs/development/tools/ocaml/oasis/default.nix
@@ -2,11 +2,11 @@
  ocamlmod, ocamlify, ounit, expect}:
 
 stdenv.mkDerivation {
-  name = "ocaml-oasis-0.4.1";
+  name = "ocaml-oasis-0.4.4";
 
   src = fetchurl {
-    url = http://forge.ocamlcore.org/frs/download.php/1355/oasis-0.4.1.tar.gz;
-    sha256 = "1lsnw9f1jh6106kphxg40qp0sia6cbkbb9ahs5y6ifnfkmllkjhj";
+    url = https://forge.ocamlcore.org/frs/download.php/1391/oasis-0.4.4.tar.gz;
+    sha256 = "0vsjpjsavxrc60xsnwl08wkxwlr10bpzn4hbrjpn7z628airpach";
   };
 
   createFindlibDestdir = true;

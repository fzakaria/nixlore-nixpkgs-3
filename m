From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ocamlPackages.ocsigen-start: 1.2.0 -> 1.4.0
Date: Sun, 03 Feb 2019 14:30:05 +0000
Message-ID: <55127.patch.65ba19a9c594@nixpkgs.nixlore.dev>
In-Reply-To: <55127@nixpkgs.nixlore.dev>
References: <55127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55127/commits/65ba19a9c594a1e82b64acd5008c96e0a346bf10
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocsigen-start/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsigen-start/default.nix b/pkgs/development/ocaml-modules/ocsigen-start/default.nix
index 3efd4b61b8bd..60bb2dba0372 100644
--- a/pkgs/development/ocaml-modules/ocsigen-start/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-start/default.nix
@@ -6,7 +6,7 @@
 buildOcaml rec
 {
   name = "ocsigen-start";
-  version = "1.2.0";
+  version = "1.4.0";
 
   buildInputs = [ eliom js_of_ocaml-camlp4 ];
   propagatedBuildInputs = [ pgocaml macaque safepass ocaml_pcre ocsigen-toolkit yojson ocsigen_deriving ocsigen_server resource-pooling ];
@@ -21,7 +21,7 @@ buildOcaml rec
     owner = "ocsigen";
     repo = name;
     rev = version;
-    sha256 = "11sn673vhs08z8dq7ajnaz923kg82vvz9z5v6zq171y4zgg901zj";
+    sha256 = "1kicbw5cjb9gkfmfbqf6fiwbi0rzpqgk2lzd4v6nxaiyinxm73ff";
   };
 
   meta = {

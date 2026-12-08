From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_ocamlPackages.asn1-combinators:_0.3.3_=E2=86=92_0.4?= =?utf-8?q?.1?=
Date: Tue, 08 Dec 2026 14:09:38 +0000
Message-ID: <599306.patch.4b6b1ed0b159@nixpkgs.nixlore.dev>
In-Reply-To: <599306@nixpkgs.nixlore.dev>
References: <599306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599306/commits/4b6b1ed0b159933f31fc4ed4979ca68237f24b3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/asn1-combinators/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/asn1-combinators/default.nix b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
index 0a2f4a34f6fe..41a1fd640713 100644
--- a/pkgs/development/ocaml-modules/asn1-combinators/default.nix
+++ b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
@@ -11,11 +11,11 @@ buildDunePackage (finalAttrs: {
   minimalOCamlVersion = "4.13.0";
 
   pname = "asn1-combinators";
-  version = "0.3.3";
+  version = "0.4.1";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-asn1-combinators/releases/download/v${finalAttrs.version}/asn1-combinators-${finalAttrs.version}.tbz";
-    hash = "sha256-9NFZqL2nw7GGpIAUSOh5zO0TZ5nGiuxR+zc85OEoSxE=";
+    hash = "sha256-FaeZd8BsmCgpZWlVcILKkl1UP6CHG2t44UnWEQidCHE=";
   };
 
   propagatedBuildInputs = [ ptime ];

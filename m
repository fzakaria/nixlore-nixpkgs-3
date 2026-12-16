From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cpdf: 2.9.3 -> 2.9.4
Date: Wed, 16 Dec 2026 19:11:33 +0000
Message-ID: <603353.patch.7696951eb663@nixpkgs.nixlore.dev>
In-Reply-To: <603353@nixpkgs.nixlore.dev>
References: <603353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603353/commits/7696951eb663005b5b9c68991c7dabfba31a1d37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cpdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cpdf/default.nix b/pkgs/development/ocaml-modules/cpdf/default.nix
index de3492876396..7cc203f7b16a 100644
--- a/pkgs/development/ocaml-modules/cpdf/default.nix
+++ b/pkgs/development/ocaml-modules/cpdf/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-cpdf";
-  version = "2.9.3";
+  version = "2.9.4";
 
   src = fetchFromGitHub {
     owner = "johnwhitington";
     repo = "cpdf-source";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rMpg0JJa9IEK1IeCo1Gyq/479On5YvaheCxZHvcTuwY=";
+    hash = "sha256-VKwZbU/mddUYQJuOshn103wZ/frhRg8BnewccDHZ+y4=";
   };
 
   nativeBuildInputs = [

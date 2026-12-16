From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.camlpdf: 2.9.3 -> 2.9.4
Date: Wed, 16 Dec 2026 19:10:58 +0000
Message-ID: <603352.patch.45905c3ebf1f@nixpkgs.nixlore.dev>
In-Reply-To: <603352@nixpkgs.nixlore.dev>
References: <603352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603352/commits/45905c3ebf1fc105bd85413696aa074c52466985
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/camlpdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camlpdf/default.nix b/pkgs/development/ocaml-modules/camlpdf/default.nix
index 5944a59c2484..11de048e8f0a 100644
--- a/pkgs/development/ocaml-modules/camlpdf/default.nix
+++ b/pkgs/development/ocaml-modules/camlpdf/default.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.9.3";
+  version = "2.9.4";
   pname = "ocaml${ocaml.version}-camlpdf";
 
   src = fetchFromGitHub {
     owner = "johnwhitington";
     repo = "camlpdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qXOHF0c+y10tSH6Ns9SqnpXryMfKCyUWWP3IqrcKOaU=";
+    hash = "sha256-9wLxd/DObCNdid0XoWHXk7mhebBQhAtDgAWYVBaVHHs=";
   };
 
   nativeBuildInputs = [

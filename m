From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] harec: 0.26.0 -> 0.26.3
Date: Thu, 24 Dec 2026 10:37:32 +0000
Message-ID: <606847.patch.3e1d7ed2b916@nixpkgs.nixlore.dev>
In-Reply-To: <606847@nixpkgs.nixlore.dev>
References: <606847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606847/commits/3e1d7ed2b9162c5170efe08dcc98634af5963305
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harec/package.nix b/pkgs/by-name/ha/harec/package.nix
index 6b6c6290a071..487b2937e8f8 100644
--- a/pkgs/by-name/ha/harec/package.nix
+++ b/pkgs/by-name/ha/harec/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "harec";
-  version = "0.26.0";
+  version = "0.26.3";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "harec";
     tag = finalAttrs.version;
-    hash = "sha256-azj37C+Uw8wqy0lf3g/kB353iufY6P7Rf20aLCRp9a8=";
+    hash = "sha256-D6CtTesIQNrVhILkSUzurLM2rpsEk4/46/HLDnMw6qY=";
   };
 
   nativeBuildInputs = [ qbe ];

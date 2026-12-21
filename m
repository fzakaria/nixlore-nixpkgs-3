From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.csexp: 1.5.2 -> 1.6.0
Date: Mon, 21 Dec 2026 19:57:55 +0000
Message-ID: <605680.patch.4914c09d5beb@nixpkgs.nixlore.dev>
In-Reply-To: <605680@nixpkgs.nixlore.dev>
References: <605680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605680/commits/4914c09d5bebbdbb7638d7b2ada2ac5d82079bfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/csexp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/csexp/default.nix b/pkgs/development/ocaml-modules/csexp/default.nix
index 5e678aec876a..b1e256be25c0 100644
--- a/pkgs/development/ocaml-modules/csexp/default.nix
+++ b/pkgs/development/ocaml-modules/csexp/default.nix
@@ -7,11 +7,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "csexp";
-  version = "1.5.2";
+  version = "1.6.0";
 
   src = fetchurl {
     url = "https://github.com/ocaml-dune/csexp/releases/download/${finalAttrs.version}/csexp-${finalAttrs.version}.tbz";
-    hash = "sha256-GhTdBLtDeaQZkCSFUGKMd5E6nAfzw1wTcLaWDml3h/8=";
+    hash = "sha256-g82F86+dN9LaaCBc9erTTzR85FGMxQcFkT+oRLJFAqU=";
   };
 
   minimalOCamlVersion = "4.03";

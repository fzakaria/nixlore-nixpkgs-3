From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mad: 0.5.3 -> 0.5.4
Date: Thu, 24 Dec 2026 19:53:52 +0000
Message-ID: <607011.patch.10fbc92403c3@nixpkgs.nixlore.dev>
In-Reply-To: <607011@nixpkgs.nixlore.dev>
References: <607011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607011/commits/10fbc92403c3cfe876015fb24a0f6d6ff68daab3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mad/default.nix b/pkgs/development/ocaml-modules/mad/default.nix
index 65478fe093d1..a9f32cb9eccd 100644
--- a/pkgs/development/ocaml-modules/mad/default.nix
+++ b/pkgs/development/ocaml-modules/mad/default.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mad";
-  version = "0.5.3";
+  version = "0.5.4";
 
   minimalOCamlVersion = "4.06";
 
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-mad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rSFzWyUYTrGL7GvVsY5qKdCXqY/XJQkuBerexG838jc=";
+    hash = "sha256-Zv/yc0206zYPOzR0IJgkQXsyNi9vv1sTToXqBsdbPX8=";
   };
 
   buildInputs = [ dune-configurator ];

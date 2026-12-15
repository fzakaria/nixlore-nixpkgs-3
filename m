From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dream-pure: 1.0.0 -> 2.0.0
Date: Tue, 15 Dec 2026 12:22:10 +0000
Message-ID: <602745.patch.18d13b9d420f@nixpkgs.nixlore.dev>
In-Reply-To: <602745@nixpkgs.nixlore.dev>
References: <602745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602745/commits/18d13b9d420fc27e00a77f4bba30f3e3bd5baa0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dream/pure.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dream/pure.nix b/pkgs/development/ocaml-modules/dream/pure.nix
index 2a414132c481..42be8f0e1775 100644
--- a/pkgs/development/ocaml-modules/dream/pure.nix
+++ b/pkgs/development/ocaml-modules/dream/pure.nix
@@ -12,11 +12,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "dream-pure";
-  version = "1.0.0";
+  version = "2.0.0";
 
   src = fetchurl {
     url = "https://github.com/camlworks/dream/releases/download/${finalAttrs.version}/dream-${finalAttrs.version}.tbz";
-    hash = "sha256-vrNn6aviUJfGxDxGbm7ZrDJJI9sKzczazoNl9SEPhW4=";
+    hash = "sha256-MAI179MiB6eUhnODu/lYzkFNH8qPvd+eybNBp39/psg=";
   };
 
   buildInputs = [ lwt_ppx ];

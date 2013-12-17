From: "Malcolm Matalka" <mmatalka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Add reference to old opam version
Date: Tue, 17 Dec 2013 22:22:52 +0000
Message-ID: <1393.patch.45216ca46632@nixpkgs.nixlore.dev>
In-Reply-To: <1393@nixpkgs.nixlore.dev>
References: <1393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1393/commits/45216ca466320cbafa70f98b420f4ff26fd7c5dd
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d52cee8adb09..3522f381046f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3017,6 +3017,7 @@ let
 
     pycaml = callPackage ../development/ocaml-modules/pycaml { };
 
+    opam_1_0_0 = callPackage ../development/tools/ocaml/opam/1.0.0.nix { };
     opam = callPackage ../development/tools/ocaml/opam/1.1.0.nix { };
   };
 

From: "Matteo Scarlata" <scarlata.matteo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unison: use default version of OCaml
Date: Sat, 14 Mar 2020 23:16:15 +0000
Message-ID: <82619.patch.8b1eeba0fc86@nixpkgs.nixlore.dev>
In-Reply-To: <82619@nixpkgs.nixlore.dev>
References: <82619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82619/commits/8b1eeba0fc86aae20024b6ff04b3b4337dea5555
X-GitHub-Login: winterdeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 310afc15b1f9..311d5d2f9480 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22044,7 +22044,6 @@ in
 
   unison = callPackage ../applications/networking/sync/unison {
     enableX11 = config.unison.enableX11 or true;
-    ocamlPackages = ocaml-ng.ocamlPackages_4_09;
   };
 
   unpaper = callPackage ../tools/graphics/unpaper { };

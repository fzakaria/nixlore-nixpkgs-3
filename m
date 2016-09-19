From: "Kirill Boltaev" <aske@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] opam_1_0_0: explicitly specify ocaml version
Date: Mon, 19 Sep 2016 18:31:49 +0000
Message-ID: <18765.patch.43d6264f61e9@nixpkgs.nixlore.dev>
In-Reply-To: <18765@nixpkgs.nixlore.dev>
References: <18765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18765/commits/43d6264f61e9456f0514b93ff81d0a03808829b8
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bf3d766610b..4c70b399bd43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5050,7 +5050,7 @@ in
     nodejs = nodejs-0_10;
   };
 
-  inherit (ocamlPackages) opam_1_0_0;
+  inherit (ocaml-ng.ocamlPackages_4_01_0) opam_1_0_0;
   inherit (ocaml-ng.ocamlPackages_4_01_0) opam_1_1;
   inherit (ocamlPackages) opam;
 

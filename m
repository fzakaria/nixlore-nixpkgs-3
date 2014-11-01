From: "Allan Espinosa" <allan.espinosa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update the sha256sum of the new MacVim build
Date: Sat, 01 Nov 2014 14:22:21 +0000
Message-ID: <4761.patch.21880ab6fb26@nixpkgs.nixlore.dev>
In-Reply-To: <4761@nixpkgs.nixlore.dev>
References: <4761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4761/commits/21880ab6fb2622e2bd13049c0807ab1f9300b5f4
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct the update from #4576
---
 pkgs/applications/editors/vim/macvim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index 8fc3a4108d2d..d7156321f1db 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     owner = "genoma";
     repo = "macvim";
     rev = "f9c084b97fa9d5cad2448dfd3eff3d9b7f0fac59";
-    sha256 = "190bngg8m4bwqcia7w24gn7mmqkhk0mavxy81ziwysam1f652ymf";
+    sha256 = "1f6l39s6cgyzzr9ix729axmc299mpl29abbc7571g4vply17m7nv";
   };
 
   enableParallelBuilding = true;

From: "Stanislas" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] Update pkgs/applications/editors/vscode/vscodium.nix
Date: Mon, 29 Apr 2019 13:44:36 +0000
Message-ID: <60423.patch.7d74e3e9a427@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423/commits/7d74e3e9a427d8b7c7d759e2466df562effdbfb6
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/applications/editors/vscode/vscodium.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index ca4ab3adaf38..d83342caeef6 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -17,7 +17,7 @@ let
     "x86_64-darwin" = "e393be5dd82ea1900e3a0597b6cb2e4c924b6acda4297d9d3eff5abcc857f32c";
   }.${system};
 in
-  callPackage ./generic.nix (args // rec {
+  callPackage ./generic.nix rec {
 
     version = "1.33.1";
     pname = "vscodium";

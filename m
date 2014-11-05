From: "David Rusu" <davidrusu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed whitespace issue
Date: Wed, 05 Nov 2014 19:16:48 +0000
Message-ID: <4847.patch.bb8614ffd045@nixpkgs.nixlore.dev>
In-Reply-To: <4847@nixpkgs.nixlore.dev>
References: <4847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4847/commits/bb8614ffd04543b3341c157d942c715125545047
X-GitHub-Login: davidrusu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/hasklig/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/hasklig/default.nix b/pkgs/data/fonts/hasklig/default.nix
index 7472457f246f..86002323428f 100644
--- a/pkgs/data/fonts/hasklig/default.nix
+++ b/pkgs/data/fonts/hasklig/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
 
   sourceRoot = ".";
   
-  phases = [ "unpackPhase" "installPhase"];
+  phases = [ "unpackPhase" "installPhase" ];
 
   installPhase = ''
     mkdir -p $out/share/fonts/opentype

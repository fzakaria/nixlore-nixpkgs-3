From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] instead: fix codestyle
Date: Sat, 17 Aug 2013 20:25:01 +0000
Message-ID: <841.patch.54701f7f2f9c@nixpkgs.nixlore.dev>
In-Reply-To: <841@nixpkgs.nixlore.dev>
References: <841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/841/commits/54701f7f2f9c44ae2bcc7b44b036a23c43272d06
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/instead/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/instead/default.nix b/pkgs/games/instead/default.nix
index 38b7a6209a67..6ab6b8d79d7b 100644
--- a/pkgs/games/instead/default.nix
+++ b/pkgs/games/instead/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   configurePhase = ''
     { echo 2; echo $out; } | ./configure.sh
-    '';
+  '';
 
   inherit games;
 
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
       unzip $a
     done
     popd
-    '';
+  '';
 
   meta = {
     description = "Simple text adventure interpreter for Unix and Windows";

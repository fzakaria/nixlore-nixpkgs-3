From: "Artjom Vejsel" <akawolf0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qtox: 20150821 -> 20150925
Date: Fri, 25 Sep 2015 16:52:02 +0000
Message-ID: <10063.patch.1bfa084cdc51@nixpkgs.nixlore.dev>
In-Reply-To: <10063@nixpkgs.nixlore.dev>
References: <10063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10063/commits/1bfa084cdc51fa8bcaee4225c9e0a0d2923b8bb0
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/qtox/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/qtox/default.nix b/pkgs/applications/networking/instant-messengers/qtox/default.nix
index 5863eb0d8055..170702e44d13 100644
--- a/pkgs/applications/networking/instant-messengers/qtox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/qtox/default.nix
@@ -3,16 +3,16 @@
   pango, atk, qrencode, ffmpeg, filter-audio, makeWrapper }:
 
 let
-  revision = "2f6b5e052f2a625d506e83f880c5d68b49118f95";
+  revision = "1673b43e26c853f6446f228fec083af166cbf446";
 in
 
 stdenv.mkDerivation rec {
-  name = "qtox-dev-20150821";
+  name = "qtox-dev-20150925";
 
   src = fetchgit {
       url = "https://github.com/tux3/qTox.git";
       rev = "${revision}";
-      md5 = "b2f9cf283136b6e558876ca2e6d128a3";
+      md5 = "785f5b305cdcdf777d93ee823a5b9f49";
   };
 
   buildInputs =

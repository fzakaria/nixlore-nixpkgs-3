From: "Milosh Zechevich" <zechevichmilosh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated sha256
Date: Wed, 18 Mar 2020 21:52:23 +0000
Message-ID: <82887.patch.f73fd1a5ff7b@nixpkgs.nixlore.dev>
In-Reply-To: <82887@nixpkgs.nixlore.dev>
References: <82887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82887/commits/f73fd1a5ff7b86056ec4daad23fc3f63c850dd50
X-GitHub-Login: miloszeka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated sha256 due to a new Unity Hub release
---
 pkgs/development/tools/unityhub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index f52d790c1063..79a3d9a5d93d 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -17,7 +17,7 @@ appimageTools.wrapType2 rec {
 
   src = fetchurl {
     url = "https://public-cdn.cloud.unity3d.com/hub/prod/UnityHub.AppImage";
-    sha256 = "1rx7ih94ig3pd1yx1d3fpx7zpixq3j5birkpnzkh778qqsdrg0nf";
+    sha256 = "05p5kqbwgqyk2aw2lix5dk1ql16aj6iczxrc63a1l0vj8wrha7z4";
   };
 
   meta = with stdenv.lib; {

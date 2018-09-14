From: "1000101" <jan.hrnko@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] trezord: 2.0.14 -> 2.0.19
Date: Fri, 14 Sep 2018 12:02:21 +0000
Message-ID: <46644.patch.fde075031023@nixpkgs.nixlore.dev>
In-Reply-To: <46644@nixpkgs.nixlore.dev>
References: <46644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46644/commits/fde0750310235d379d088e0dd8c41574a730baa1
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trezord/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
index 7651614ca4e8..397d303194ba 100644
--- a/pkgs/servers/trezord/default.nix
+++ b/pkgs/servers/trezord/default.nix
@@ -18,8 +18,8 @@ buildGoPackage rec {
 
   meta = with stdenv.lib; {
     description = "TREZOR Communication Daemon aka TREZOR Bridge";
-    homepage = https://mytrezor.com;
-    license = licenses.gpl3;
+    homepage = https://trezor.io;
+    license = licenses.lgpl3;
     maintainers = with stdenv.lib.maintainers; [ canndrew jb55 1000101];
     platforms = platforms.linux;
   };

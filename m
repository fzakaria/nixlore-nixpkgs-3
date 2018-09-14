From: "1000101" <jan.hrnko@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] trezord: 2.0.14 -> 2.0.19
Date: Fri, 14 Sep 2018 14:06:57 +0000
Message-ID: <46648.patch.4a17612d3300@nixpkgs.nixlore.dev>
In-Reply-To: <46648@nixpkgs.nixlore.dev>
References: <46648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46648/commits/4a17612d3300aeb931cc64684d78d7b405750e50
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trezord/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
index da2574dace96..397d303194ba 100644
--- a/pkgs/servers/trezord/default.nix
+++ b/pkgs/servers/trezord/default.nix
@@ -18,8 +18,6 @@ buildGoPackage rec {
 
   meta = with stdenv.lib; {
     description = "TREZOR Communication Daemon aka TREZOR Bridge";
-    homepage = https://mytrezor.com;
-    license = licenses.gpl3;
     homepage = https://trezor.io;
     license = licenses.lgpl3;
     maintainers = with stdenv.lib.maintainers; [ canndrew jb55 1000101];

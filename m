From: =?utf-8?q?J=C3=A1n_Hrnko?= <jan.hrnko@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update default.nix
Date: Fri, 14 Sep 2018 12:02:22 +0000
Message-ID: <46644.patch.80be689fa0d3@nixpkgs.nixlore.dev>
In-Reply-To: <46644@nixpkgs.nixlore.dev>
References: <46644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46644/commits/80be689fa0d3b09c1338c78d5ac68161608e54b8
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trezord/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
index 397d303194ba..c147260a8f61 100644
--- a/pkgs/servers/trezord/default.nix
+++ b/pkgs/servers/trezord/default.nix
@@ -20,7 +20,7 @@ buildGoPackage rec {
     description = "TREZOR Communication Daemon aka TREZOR Bridge";
     homepage = https://trezor.io;
     license = licenses.lgpl3;
-    maintainers = with stdenv.lib.maintainers; [ canndrew jb55 1000101];
+    maintainers = with stdenv.lib.maintainers; [ canndrew jb55 "1000101"];
     platforms = platforms.linux;
   };
 }

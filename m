From: =?utf-8?q?J=C3=A1n_Hrnko?= <jan.hrnko@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update default.nix
Date: Fri, 14 Sep 2018 14:06:58 +0000
Message-ID: <46648.patch.ab877601e65a@nixpkgs.nixlore.dev>
In-Reply-To: <46648@nixpkgs.nixlore.dev>
References: <46648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46648/commits/ab877601e65a30e876b8562a2b5c26cb39e7eed5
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

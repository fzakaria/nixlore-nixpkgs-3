From: =?utf-8?q?J=C3=A1n_Hrnko?= <jan.hrnko@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Corrected maintainers
Date: Fri, 14 Sep 2018 16:25:54 +0000
Message-ID: <46658.patch.5369c8dcfb5a@nixpkgs.nixlore.dev>
In-Reply-To: <46658@nixpkgs.nixlore.dev>
References: <46658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46658/commits/5369c8dcfb5ad5cc0a7022211b6154afff731e8a
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers."1000101"
---
 pkgs/servers/trezord/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
index 3cd1815163f8..844e5d664afa 100644
--- a/pkgs/servers/trezord/default.nix
+++ b/pkgs/servers/trezord/default.nix
@@ -20,7 +20,7 @@ buildGoPackage rec {
     description = "TREZOR Communication Daemon aka TREZOR Bridge";
     homepage = https://trezor.io;
     license = licenses.lgpl3;
-    maintainers = with maintainers; [ canndrew jb55 "1000101"];
+    maintainers = with maintainers; [ canndrew jb55 maintainers."1000101"];
     platforms = platforms.linux;
   };
 }

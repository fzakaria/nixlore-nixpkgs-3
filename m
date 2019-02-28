From: "Petr Kracik" <petrkr@petrkr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] trezor-cipiher-key-value: changed license to GPLv3
Date: Thu, 28 Feb 2019 23:56:50 +0000
Message-ID: <56551.patch.85a5eae408ff@nixpkgs.nixlore.dev>
In-Reply-To: <56551@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551/commits/85a5eae408ff6fa668061961c7efc3dbf255d242
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/trezor-cipher-key-value/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/trezor-cipher-key-value/default.nix b/pkgs/tools/misc/trezor-cipher-key-value/default.nix
index 570caba697d4..a5dc1a0756d2 100644
--- a/pkgs/tools/misc/trezor-cipher-key-value/default.nix
+++ b/pkgs/tools/misc/trezor-cipher-key-value/default.nix
@@ -30,7 +30,7 @@ buildGoPackage rec {
   meta = with stdenv.lib; {
     description = "Pipeline utlility to encrypt/decrypt values using TREZOR device";
     homepage = https://www.github.com/xaionaro-go/trezorCipherKeyValue;
-    license = stdenv.lib.licenses.unfree;
+    license = stdenv.lib.licenses.gpl3;
     maintainers = with maintainers; [ petrkr ];
     platforms = platforms.linux;
   };

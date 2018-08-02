From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] refind: add license
Date: Thu, 02 Aug 2018 14:34:39 +0000
Message-ID: <44358.patch.94d090ba8c1a@nixpkgs.nixlore.dev>
In-Reply-To: <44358@nixpkgs.nixlore.dev>
References: <44358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44358/commits/94d090ba8c1ada666e3aac8424ce3dd017a73879
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see issue #43716
---
 pkgs/tools/bootloaders/refind/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/bootloaders/refind/default.nix b/pkgs/tools/bootloaders/refind/default.nix
index 928494667f14..73463bbef897 100644
--- a/pkgs/tools/bootloaders/refind/default.nix
+++ b/pkgs/tools/bootloaders/refind/default.nix
@@ -117,6 +117,7 @@ stdenv.mkDerivation rec {
     homepage = http://refind.sourceforge.net/;
     maintainers = [ maintainers.AndersonTorres ];
     platforms = [ "i686-linux" "x86_64-linux" ];
+    license = licenses.gpl3Plus;
   };
 
 }

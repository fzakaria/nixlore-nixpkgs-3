From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] leancrypto: add myself into .meta.maintainers
Date: Sat, 12 Dec 2026 15:20:48 +0000
Message-ID: <601400.patch.6309837fd2c2@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/6309837fd2c2edd0eb607a42130c5cde1578760c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152048.jIwQC_ZebM1pqXxu6HWYKQ8e0qxh2nUjnH5HbN1lAvA@z>

At least as long as this is a key dependency of gnutls...
---
 pkgs/by-name/le/leancrypto/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 0e15db46acf2..1904b4bfe344 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation rec {
       ];
     maintainers = with lib.maintainers; [
       solomonv
+      vcunat
     ];
     platforms = lib.platforms.all;
   };

From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] animeko: remove unused libgcrypt
Date: Fri, 18 Dec 2026 17:04:20 +0000
Message-ID: <604308.patch.04515a91be92@nixpkgs.nixlore.dev>
In-Reply-To: <604308@nixpkgs.nixlore.dev>
References: <604308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604308/commits/04515a91be9243545aa349cdc9b31b05bd55be24
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/animeko/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index 5dd297d61972..51b6ae605ddb 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -24,7 +24,6 @@
   libogg,
   chromaprint,
   protobuf_21,
-  libgcrypt,
   libdvdnav,
   libsecret,
   aribb24,
@@ -186,7 +185,6 @@ stdenv.mkDerivation (finalAttrs: {
     libogg
     chromaprint
     protobuf_21
-    libgcrypt
     libsecret
     aribb24
     twolame

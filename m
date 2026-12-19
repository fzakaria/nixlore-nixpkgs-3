From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sngrep: remove unused libgcrypt
Date: Sat, 19 Dec 2026 14:25:24 +0000
Message-ID: <604682.patch.14cdc5c519b2@nixpkgs.nixlore.dev>
In-Reply-To: <604682@nixpkgs.nixlore.dev>
References: <604682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604682/commits/14cdc5c519b247005ec02f3268f3311ba9ee5925
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sngrep/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
index db161f3dec48..135d7b1cb5b2 100644
--- a/pkgs/by-name/sn/sngrep/package.nix
+++ b/pkgs/by-name/sn/sngrep/package.nix
@@ -4,7 +4,6 @@
   autoconf,
   automake,
   fetchFromGitHub,
-  libgcrypt,
   libpcap,
   ncurses,
   openssl,
@@ -30,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libgcrypt
     libpcap
     ncurses
     openssl

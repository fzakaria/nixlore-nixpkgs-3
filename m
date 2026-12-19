From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzbget: remove unused libgcrypt
Date: Sat, 19 Dec 2026 12:23:39 +0000
Message-ID: <604624.patch.0e8295d7b3af@nixpkgs.nixlore.dev>
In-Reply-To: <604624@nixpkgs.nixlore.dev>
References: <604624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604624/commits/0e8295d7b3afc80ddf71d04eb7e392d38be05c00
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzbget/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nz/nzbget/package.nix b/pkgs/by-name/nz/nzbget/package.nix
index 4cd13e99a1f3..b9c155e95dcd 100644
--- a/pkgs/by-name/nz/nzbget/package.nix
+++ b/pkgs/by-name/nz/nzbget/package.nix
@@ -6,7 +6,6 @@
   boost,
   pkg-config,
   gnutls,
-  libgcrypt,
   libpar2,
   libcap,
   libsigcxx_2_0,
@@ -56,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     gnutls
-    libgcrypt
     libpar2
     libcap
     libsigcxx_2_0

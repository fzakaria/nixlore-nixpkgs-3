From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] libgcrypt: 1.12.4 -> 1.12.5
Date: Sat, 12 Dec 2026 15:19:14 +0000
Message-ID: <601400.patch.4a74d0e21ab4@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/4a74d0e21ab408cd9f0fc1e03a1bc8bf03ff5d9a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151914.uQRIoVZvlhwg_3v3jaauDvcTTh4xvzGqjb1a-tmo2LU@z>

---
 pkgs/by-name/li/libgcrypt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgcrypt/package.nix b/pkgs/by-name/li/libgcrypt/package.nix
index 0b3c35895961..cf9b7d147e9d 100644
--- a/pkgs/by-name/li/libgcrypt/package.nix
+++ b/pkgs/by-name/li/libgcrypt/package.nix
@@ -17,11 +17,11 @@ assert enableCapabilities -> stdenv.hostPlatform.isLinux;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgcrypt";
-  version = "1.12.4";
+  version = "1.12.5";
 
   src = fetchurl {
     url = "mirror://gnupg/libgcrypt/libgcrypt-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-139o9Ih5UQ55ovZZd8zGiYF4HqCSPlvf+sKhk+o9Zg4=";
+    hash = "sha256-5E8wcb1mtrBreYKvQr7ygAGYT36iQPn6dLV1ICaGy90=";
   };
 
   outputs = [

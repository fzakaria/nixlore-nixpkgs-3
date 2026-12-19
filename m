From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfs3g: 2026.11.30 -> 2026.12.17
Date: Sat, 19 Dec 2026 02:56:23 +0000
Message-ID: <604497.patch.63dbec46d97f@nixpkgs.nixlore.dev>
In-Reply-To: <604497@nixpkgs.nixlore.dev>
References: <604497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604497/commits/63dbec46d97f780a91e1f9701d268ac0ed43cccc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4fb3d947634e71bf8cef96fc95bba16cd0d27a26)
---
 pkgs/by-name/nt/ntfs3g/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntfs3g/package.nix b/pkgs/by-name/nt/ntfs3g/package.nix
index 45c030fa623e..7e43b4acdbf1 100644
--- a/pkgs/by-name/nt/ntfs3g/package.nix
+++ b/pkgs/by-name/nt/ntfs3g/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntfs3g";
-  version = "2026.11.30";
+  version = "2026.12.17";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tuxera";
     repo = "ntfs-3g";
     tag = finalAttrs.version;
-    hash = "sha256-Tlc6iwiFeiNAEftjaHZChI1rkW/J/6nzCckYNCL68fY=";
+    hash = "sha256-xFce49WS+rwaFyEShAISjD4gagu4DTz2Kq3piZrCLN4=";
   };
 
   buildInputs = [

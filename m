From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psi-plus: remove unused libgcrypt
Date: Sat, 19 Dec 2026 13:06:18 +0000
Message-ID: <604647.patch.8d3a0795b7f2@nixpkgs.nixlore.dev>
In-Reply-To: <604647@nixpkgs.nixlore.dev>
References: <604647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604647/commits/8d3a0795b7f27c211aa042d07b6c7c58d43f84b2
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psi-plus/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ps/psi-plus/package.nix b/pkgs/by-name/ps/psi-plus/package.nix
index 2017bd7e1bd6..0b26a32c0a5e 100644
--- a/pkgs/by-name/ps/psi-plus/package.nix
+++ b/pkgs/by-name/ps/psi-plus/package.nix
@@ -7,7 +7,6 @@
   kdePackages,
   libxscrnsaver,
   hunspell,
-  libgcrypt,
   libgpg-error,
   usrsctp,
 
@@ -72,7 +71,6 @@ stdenv.mkDerivation rec {
     kdePackages.qca
     libxscrnsaver
     hunspell
-    libgcrypt
     libgpg-error
     usrsctp
     kdePackages.qtkeychain

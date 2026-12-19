From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psi-plus: remove unused libgcrypt, libgpg-error
Date: Sat, 19 Dec 2026 13:06:18 +0000
Message-ID: <604647.patch.306f3e70e169@nixpkgs.nixlore.dev>
In-Reply-To: <604647@nixpkgs.nixlore.dev>
References: <604647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604647/commits/306f3e70e1694186c7e4868175eb3169e0c7e602
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psi-plus/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ps/psi-plus/package.nix b/pkgs/by-name/ps/psi-plus/package.nix
index 2017bd7e1bd6..eb44df289523 100644
--- a/pkgs/by-name/ps/psi-plus/package.nix
+++ b/pkgs/by-name/ps/psi-plus/package.nix
@@ -7,8 +7,6 @@
   kdePackages,
   libxscrnsaver,
   hunspell,
-  libgcrypt,
-  libgpg-error,
   usrsctp,
 
   chatType ? "basic", # See the assertion below for available options
@@ -72,8 +70,6 @@ stdenv.mkDerivation rec {
     kdePackages.qca
     libxscrnsaver
     hunspell
-    libgcrypt
-    libgpg-error
     usrsctp
     kdePackages.qtkeychain
   ]

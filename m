From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: remove unused libgcrypt
Date: Sat, 19 Dec 2026 13:38:15 +0000
Message-ID: <604658.patch.dc5c8232e32f@nixpkgs.nixlore.dev>
In-Reply-To: <604658@nixpkgs.nixlore.dev>
References: <604658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604658/commits/dc5c8232e32f2b60fc53600e45940b7bf19c3dc2
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index a38566fbe0c2..4dbc0ff5282f 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -15,7 +15,6 @@
   libdbusmenu,
   libdbusmenu-gtk3,
   libepoxy,
-  libgcrypt,
   libgpg-error,
   lz4,
   nspr,
@@ -52,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     libdbusmenu
     libdbusmenu-gtk3
     libepoxy
-    libgcrypt
     libgpg-error
     lz4
     nspr

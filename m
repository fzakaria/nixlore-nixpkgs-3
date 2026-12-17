From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi: remove unused libgcrypt and libgpg-error
Date: Thu, 17 Dec 2026 18:14:51 +0000
Message-ID: <603874.patch.b13db9e45cb7@nixpkgs.nixlore.dev>
In-Reply-To: <603874@nixpkgs.nixlore.dev>
References: <603874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603874/commits/b13db9e45cb738ab472832d910122cb4db43b015
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/unwrapped.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index b9c16ec5cedf..8c38d3960c06 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -14,8 +14,6 @@
   yasm,
   python3Packages,
   libxcrypt,
-  libgcrypt,
-  libgpg-error,
   libunistring,
   boost,
   avahi,
@@ -345,8 +343,6 @@ stdenv.mkDerivation (
       dcadec
       libuuid
       libxcrypt
-      libgcrypt
-      libgpg-error
       libunistring
       libcrossguid
       libplist

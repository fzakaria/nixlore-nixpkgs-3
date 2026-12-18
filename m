From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroshare: switch from libgnome-keyring to libsecret
Date: Fri, 18 Dec 2026 09:07:23 +0000
Message-ID: <604114.patch.a0eba504737e@nixpkgs.nixlore.dev>
In-Reply-To: <604114@nixpkgs.nixlore.dev>
References: <604114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604114/commits/a0eba504737e36aa1765fb4b45c44d5c9530ef46
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroshare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/retroshare/package.nix b/pkgs/by-name/re/retroshare/package.nix
index de45273237a2..b8eeb9dd3a6c 100644
--- a/pkgs/by-name/re/retroshare/package.nix
+++ b/pkgs/by-name/re/retroshare/package.nix
@@ -15,7 +15,7 @@
   rapidjson,
   libxscrnsaver,
   libsForQt5,
-  libgnome-keyring,
+  libsecret,
 }:
 
 stdenv.mkDerivation rec {
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     libsForQt5.qtmultimedia
     libsForQt5.qtx11extras
     libsForQt5.qtbase
-    libgnome-keyring
+    libsecret
     bzip2
     libxscrnsaver
     libxml2

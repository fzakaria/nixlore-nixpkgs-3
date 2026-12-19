From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wemeet: remove unused libgcrypt
Date: Sat, 19 Dec 2026 15:31:59 +0000
Message-ID: <604707.patch.ef8da5f001d7@nixpkgs.nixlore.dev>
In-Reply-To: <604707@nixpkgs.nixlore.dev>
References: <604707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604707/commits/ef8da5f001d7a34cad6d5e5bbf5c9aa7433dc00d
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wemeet/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 227c72f898e9..b334b02350f2 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -15,7 +15,6 @@
   libice,
   desktop-file-utils,
   libpulseaudio,
-  libgcrypt,
   dbus,
   systemd,
   udev,
@@ -246,7 +245,6 @@ stdenv.mkDerivation {
     libxtst
     desktop-file-utils
     libpulseaudio
-    libgcrypt
     dbus
     systemd
     udev

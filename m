From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: remove unused curlWithGnuTls
Date: Sat, 02 Jan 2027 13:20:57 +0000
Message-ID: <610552.patch.835c8afa269f@nixpkgs.nixlore.dev>
In-Reply-To: <610552@nixpkgs.nixlore.dev>
References: <610552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610552/commits/835c8afa269f43d7e999d580e46e7026a5713e10
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify/linux.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 962e4a2569f7..89b08e776bbb 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -40,7 +40,6 @@
   dbus,
   expat,
   ffmpeg_7-headless,
-  curlWithGnuTls,
   zlib,
   zenity,
   at-spi2-atk,
@@ -73,7 +72,6 @@ let
     atk
     cairo
     cups
-    curlWithGnuTls
     dbus
     expat
     ffmpeg_7-headless # Requires libavcodec < 62

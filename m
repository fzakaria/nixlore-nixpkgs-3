From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwjs-ffmpeg-prebuilt: 0.114.2 -> 0.122.0
Date: Mon, 24 Aug 2026 14:34:51 +0000
Message-ID: <556091.patch.32016712e925@nixpkgs.nixlore.dev>
In-Reply-To: <556091@nixpkgs.nixlore.dev>
References: <556091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556091/commits/32016712e925527c8d6e8de7a9068425fdf9ce7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs-ffmpeg-prebuilt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nw/nwjs-ffmpeg-prebuilt/package.nix b/pkgs/by-name/nw/nwjs-ffmpeg-prebuilt/package.nix
index e564a52ff5ac..44a4483daf0c 100644
--- a/pkgs/by-name/nw/nwjs-ffmpeg-prebuilt/package.nix
+++ b/pkgs/by-name/nw/nwjs-ffmpeg-prebuilt/package.nix
@@ -7,7 +7,7 @@
 
 let
   bits = if stdenv.hostPlatform.is64bit then "x64" else "ia32";
-  version = "0.114.2";
+  version = "0.122.0";
 in
 stdenv.mkDerivation {
   pname = "nwjs-ffmpeg-prebuilt";
@@ -16,8 +16,8 @@ stdenv.mkDerivation {
   src =
     let
       hashes = {
-        "x64" = "sha256-pjQonrh+UVBIL464FpeFonng6lsHdbqozy2Ye3YLfWM=";
-        "ia32" = "sha256-pjQonrh+UVBIL464FpeFonng6lsHdbqozy2Ye3YLfWM=";
+        "x64" = "sha256-izsHmm6Jucwk0RFsJI/CdaAcA+ofg+p213cfJl/KUV8=";
+        "ia32" = "sha256-izsHmm6Jucwk0RFsJI/CdaAcA+ofg+p213cfJl/KUV8=";
       };
     in
     fetchurl {

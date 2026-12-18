From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-notification: 0.9.4 -> ffmpeg-7
Date: Fri, 18 Dec 2026 21:13:11 +0000
Message-ID: <604409.patch.8dde85b60afa@nixpkgs.nixlore.dev>
In-Reply-To: <604409@nixpkgs.nixlore.dev>
References: <604409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604409/commits/8dde85b60afa37d89ef6f2174d7765f128443cde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-notification/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-notification/package.nix b/pkgs/by-name/mp/mpd-notification/package.nix
index 8f172398b6fc..6b146863fecf 100644
--- a/pkgs/by-name/mp/mpd-notification/package.nix
+++ b/pkgs/by-name/mp/mpd-notification/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpd-notification";
-  version = "0.9.4";
+  version = "ffmpeg-7";
 
   src = fetchFromGitHub {
     owner = "eworm-de";
     repo = "mpd-notification";
     rev = finalAttrs.version;
-    hash = "sha256-MzQX4rR+aGUNkKCGE+NuFTOM1TnPvT1dgYqSXZOD+GA=";
+    hash = "sha256-i0671GeWj3P9c+A1NjbUqbCBbWsQUbLRVokjivjc2P0=";
   };
 
   nativeBuildInputs = [

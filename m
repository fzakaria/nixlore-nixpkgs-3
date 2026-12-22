From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvgm: 0-unstable-2026-11-28 -> 0-unstable-2026-12-21
Date: Tue, 22 Dec 2026 01:48:43 +0000
Message-ID: <605809.patch.f4dd5c9d30c9@nixpkgs.nixlore.dev>
In-Reply-To: <605809@nixpkgs.nixlore.dev>
References: <605809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605809/commits/f4dd5c9d30c96079bdfdb22d0579f76c818de64d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvgm/package.nix b/pkgs/by-name/li/libvgm/package.nix
index 286cf4979329..8e2532274d7c 100644
--- a/pkgs/by-name/li/libvgm/package.nix
+++ b/pkgs/by-name/li/libvgm/package.nix
@@ -38,13 +38,13 @@ assert enableTools -> enableAudio && enableEmulation && enableLibplayer;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvgm";
-  version = "0-unstable-2026-11-28";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "libvgm";
-    rev = "b27cbcd54955513c4a4d88b5f5ebd9e853acca0d";
-    hash = "sha256-f6zjXY01CzZYYbyHTqObwDpVKtMxlY+G+F+BN4z1BDA=";
+    rev = "faa326bbf6818a435eddf328ca1f9e5cc34d1a42";
+    hash = "sha256-x+Sq/8ovVhNirPhR0jSu9fQMRzp1ksPXCglplLSIOEA=";
   };
 
   outputs = [

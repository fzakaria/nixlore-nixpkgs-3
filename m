From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] cosmic-settings: remove unused dependencies
Date: Mon, 14 Dec 2026 17:54:41 +0000
Message-ID: <602412.patch.6fad94b6f5cf@nixpkgs.nixlore.dev>
In-Reply-To: <602412@nixpkgs.nixlore.dev>
References: <602412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602412/commits/6fad94b6f5cff86e0c310551a0b0844604283762
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-settings/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
index f98930dbc56d..684c67ac1f11 100644
--- a/pkgs/by-name/co/cosmic-settings/package.nix
+++ b/pkgs/by-name/co/cosmic-settings/package.nix
@@ -3,17 +3,11 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
-  cmake,
   just,
   libcosmicAppHook,
   pkg-config,
-  expat,
   libinput,
-  fontconfig,
-  freetype,
   isocodes,
-  pipewire,
-  pulseaudio,
   udev,
   dav1d,
   pciutils,
@@ -54,8 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libinput
-    pipewire
-    pulseaudio
     udev
     dav1d
     pciutils

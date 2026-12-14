From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] cosmic-term: remove unused dependencies
Date: Mon, 14 Dec 2026 17:54:36 +0000
Message-ID: <602412.patch.cc0371ba22ac@nixpkgs.nixlore.dev>
In-Reply-To: <602412@nixpkgs.nixlore.dev>
References: <602412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602412/commits/cc0371ba22aca2e4f58714f632dfbfecb6432968
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-term/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index 95420efddf4f..7ab9e91a7a10 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -6,9 +6,6 @@
   pkg-config,
   just,
   libcosmicAppHook,
-  fontconfig,
-  freetype,
-  libinput,
   zstd,
   nix-update-script,
   nixosTests,
@@ -40,9 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    fontconfig
-    freetype
-    libinput
     zstd
   ];
 

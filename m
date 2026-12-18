From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t3code: sort package arguments
Date: Fri, 18 Dec 2026 19:22:45 +0000
Message-ID: <604362.patch.48a7e203b42b@nixpkgs.nixlore.dev>
In-Reply-To: <604362@nixpkgs.nixlore.dev>
References: <604362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604362/commits/48a7e203b42b875d61267a3ba2fb664bd6f0116d
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t3/t3code/unwrapped.nix | 46 ++++++++++++++--------------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 3c3e6b56ab07..8bcc802cca6c 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -1,35 +1,21 @@
 {
+  lib,
+  alsa-lib,
+  at-spi2-core,
+  cacert,
   cctools,
   copyDesktopItems,
+  dbus,
   electron_44,
+  expat,
   fetchFromGitHub,
+  fetchPnpmDeps,
+  glib,
   installShellFiles,
   jq,
-  lib,
+  libgbm,
   libicns,
   libsecret,
-  makeBinaryWrapper,
-  makeDesktopItem,
-  nix-update-script,
-  node-gyp,
-  nodejs_26,
-  pkg-config,
-  python3,
-  spdx-license-list-data,
-  stdenv,
-  writeDarwinBundle,
-  xcbuild,
-  fetchPnpmDeps,
-  pnpm_12,
-  pnpmConfigHook,
-  pnpmBuildHook,
-  cacert,
-  alsa-lib,
-  at-spi2-core,
-  dbus,
-  expat,
-  glib,
-  libgbm,
   libx11,
   libxcb,
   libxcomposite,
@@ -38,9 +24,23 @@
   libxfixes,
   libxkbcommon,
   libxrandr,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  nix-update-script,
+  node-gyp,
+  nodejs_26,
   nspr,
   nss,
+  pkg-config,
+  pnpmBuildHook,
+  pnpmConfigHook,
+  pnpm_12,
+  python3,
+  spdx-license-list-data,
+  stdenv,
   systemd,
+  writeDarwinBundle,
+  xcbuild,
 }:
 
 stdenv.mkDerivation (

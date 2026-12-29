From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] e-imzo, libdlcr, meterbridge: remove dead homepages
Date: Tue, 29 Dec 2026 04:37:53 +0000
Message-ID: <608802.patch.ea4638a83941@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/ea4638a8394105583b869c937fe9555ea3170b2e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/e-/e-imzo/package.nix      | 1 -
 pkgs/by-name/li/libdlcr/package.nix     | 1 -
 pkgs/by-name/me/meterbridge/package.nix | 1 -
 3 files changed, 3 deletions(-)

diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
index e423398390c0..92423724ee50 100644
--- a/pkgs/by-name/e-/e-imzo/package.nix
+++ b/pkgs/by-name/e-/e-imzo/package.nix
@@ -46,7 +46,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "For uzbek state web identity proving & key signing";
     mainProgram = "e-imzo";
     platforms = with lib.platforms; linux ++ darwin;
-    homepage = "https://e-imzo.soliq.uz";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/li/libdlcr/package.nix b/pkgs/by-name/li/libdlcr/package.nix
index 549e16ffbc67..2f7caad7775b 100644
--- a/pkgs/by-name/li/libdlcr/package.nix
+++ b/pkgs/by-name/li/libdlcr/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Dragon Labs CR-8 Host Driver and Utilities";
-    homepage = "https://dragnlabs.com/";
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ noderyos ];
diff --git a/pkgs/by-name/me/meterbridge/package.nix b/pkgs/by-name/me/meterbridge/package.nix
index ffcfeb7b142d..af7d5f6bc073 100644
--- a/pkgs/by-name/me/meterbridge/package.nix
+++ b/pkgs/by-name/me/meterbridge/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Various meters (VU, PPM, DPM, JF, SCO) for Jack Audio Connection Kit";
-    homepage = "http://plugin.org.uk/meterbridge/";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.nico202 ];

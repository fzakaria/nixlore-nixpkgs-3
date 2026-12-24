From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] dbus: 1.16.4 -> 1.16.6
Date: Thu, 24 Dec 2026 09:41:59 +0000
Message-ID: <606832.patch.1ae67f3ab26a@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/1ae67f3ab26adfa7ff65173a3d2d9cfa804332f6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094159.g4YJzBs22e9UI43gCQX9dApZ8e-IPb-nDLIeOAXQAag@z>

changelog: https://gitlab.freedesktop.org/dbus/dbus/-/blob/dbus-1.16.6/NEWS
diff: https://gitlab.freedesktop.org/dbus/dbus/-/compare/dbus-1.16.4...dbus-1.16.6

Fixes: CVE-2026-143951, CVE-2026-143952
(cherry picked from commit 5d7958becbe4a76b442709146576f8284fee72bb)
---
 pkgs/by-name/db/dbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 3365f016ed9e..e9dc8a852b2a 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dbus";
-  version = "1.16.4";
+  version = "1.16.6";
 
   outputs = [
     "out"
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://dbus.freedesktop.org/releases/dbus/dbus-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-0IsFUmwst5ZqX7eSENYRKxrKPRNfMVwbMC4UtLApfaw=";
+    sha256 = "sha256-siiGVI7CGiqDR7R/MvC5fskRxMrIbEIdwemsUu1NNUo=";
   };
 
   patches = [

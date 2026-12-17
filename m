From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput: 1.33.0 -> 1.33.1
Date: Thu, 17 Dec 2026 13:44:38 +0000
Message-ID: <603775.patch.440acae5772d@nixpkgs.nixlore.dev>
In-Reply-To: <603775@nixpkgs.nixlore.dev>
References: <603775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603775/commits/440acae5772d9ded29eb221bad1aea3d0989ff2d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217134438.MOB7-aAdnmC1uq0MpVPvq_zGxR1okJAWygLCoLbUCyw@z>

Diff: https://gitlab.freedesktop.org/libinput/libinput/-/compare/1.33.0...1.33.1

Changelog: https://gitlab.freedesktop.org/libinput/libinput/-/releases/1.33.1
---
 pkgs/by-name/li/libinput/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libinput/package.nix b/pkgs/by-name/li/libinput/package.nix
index cc9ee381ed64..1e59ad4ade10 100644
--- a/pkgs/by-name/li/libinput/package.nix
+++ b/pkgs/by-name/li/libinput/package.nix
@@ -53,7 +53,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libinput";
-  version = "1.33.0";
+  version = "1.33.1";
 
   outputs = [
     "bin"
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libinput";
     repo = "libinput";
     tag = finalAttrs.version;
-    hash = "sha256-4LJv98JW2UUfFpukn4L47Kt+DXb3pa8uSzew8k2uo1k=";
+    hash = "sha256-LwAxnx+/nnWavsEXnmYxHkxHukm/wvupmS5enK2ShaA=";
   };
 
   nativeBuildInputs = [

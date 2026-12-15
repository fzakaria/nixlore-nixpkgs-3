From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libinput: 1.32.0 -> 1.33.0
Date: Tue, 15 Dec 2026 11:22:36 +0000
Message-ID: <602730.patch.df4a80c852c5@nixpkgs.nixlore.dev>
In-Reply-To: <602730@nixpkgs.nixlore.dev>
References: <602730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602730/commits/df4a80c852c52704ef328ae9fec14f497e33a85c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215112236.pgaSqeTWcj1CiSI1XpluJ59ePx7np7t1ydnPDHUlQJM@z>

Diff: https://gitlab.freedesktop.org/libinput/libinput/-/compare/1.32.0...1.33.0

Changelog: https://gitlab.freedesktop.org/libinput/libinput/-/releases/1.33.0
---
 pkgs/by-name/li/libinput/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libinput/package.nix b/pkgs/by-name/li/libinput/package.nix
index ebfcd092c0a5..cc9ee381ed64 100644
--- a/pkgs/by-name/li/libinput/package.nix
+++ b/pkgs/by-name/li/libinput/package.nix
@@ -53,7 +53,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libinput";
-  version = "1.32.0";
+  version = "1.33.0";
 
   outputs = [
     "bin"
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libinput";
     repo = "libinput";
     tag = finalAttrs.version;
-    hash = "sha256-nPvnFqb/t+1IKbdDzmr5ht/BG2OAl1AJm1c24lBULoM=";
+    hash = "sha256-4LJv98JW2UUfFpukn4L47Kt+DXb3pa8uSzew8k2uo1k=";
   };
 
   nativeBuildInputs = [

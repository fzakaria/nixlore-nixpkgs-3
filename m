From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpipe: 24.15 -> 25.4
Date: Thu, 24 Dec 2026 00:46:20 +0000
Message-ID: <606719.patch.0b047733d53d@nixpkgs.nixlore.dev>
In-Reply-To: <606719@nixpkgs.nixlore.dev>
References: <606719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606719/commits/0b047733d53def352e97c0584031c93d28a038f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpipe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index df77d98078ab..9baa2dbdc06d 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -39,7 +39,7 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-L1dGNayHfzbdJ2IaHbd/wUdDo10MyYqYdTBT4gupqUk=";
+      x86_64-linux = "sha256-bFMHM4FRh79w7qdxxxXm+fqns+wMHyh8V6seYlacSUU=";
     }
     .${system} or throwSystem;
 
@@ -48,7 +48,7 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "xpipe";
-  version = "24.15";
+  version = "25.4";
 
   src = fetchzip {
     url = "https://github.com/xpipe-io/xpipe/releases/download/${version}/xpipe-portable-linux-${arch}.tar.gz";

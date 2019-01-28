From: "Sam Stites" <sam@stites.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: 3.12.1 -> 3.12.2
Date: Mon, 28 Jan 2019 20:17:21 +0000
Message-ID: <54836.patch.cb435682a4c3@nixpkgs.nixlore.dev>
In-Reply-To: <54836@nixpkgs.nixlore.dev>
References: <54836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54836/commits/cb435682a4c3de277a0cec5f8304568becf34f74
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cmake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 68d4118f0491..d400db7930fe 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -17,9 +17,9 @@ with stdenv.lib;
 let
   os = stdenv.lib.optionalString;
   majorVersion = "3.12";
-  minorVersion = "1";
+  minorVersion = "2";
   # from https://cmake.org/files/v3.12/cmake-3.12.1-SHA-256.txt
-  sha256 = "1ckswlaid3p2is1a80fmr4hgwpfsiif66giyx1z9ayhxx0n5qgf5";
+  sha256 = "19410mxgcyvk5q42phaclb1hz6rl08z4yj8iriq706p5k5bli5qg";
   version = "${majorVersion}.${minorVersion}";
 in
 

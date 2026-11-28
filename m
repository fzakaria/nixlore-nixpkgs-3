From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart-bin: 3.14.3 -> 3.14.4
Date: Sat, 28 Nov 2026 19:10:08 +0000
Message-ID: <594674.patch.6f8a3378905a@nixpkgs.nixlore.dev>
In-Reply-To: <594674@nixpkgs.nixlore.dev>
References: <594674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594674/commits/6f8a3378905ae0ba60f72c3a126b9f53c3541584
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index 88927f917d28..e1727374a735 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dart";
-  version = "3.14.3";
+  version = "3.14.4";
 
   src =
     let
@@ -25,10 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
         aarch64-darwin = "macos-arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-ZI696WKqszQJnctfm7vOfFjnuJo0OuiygpDJcjv6vgI=";
-        aarch64-linux = "sha256-1GF5dmj1RF0o7zHy1QCthRSY3e91oYDLPeyl56Lfbpo=";
-        riscv64-linux = "sha256-SdIdJYeQj69MD8waL3eaYlmQfA/S9GuRTZOFcDiU43Q=";
-        aarch64-darwin = "sha256-iC2yfl92qy96QN7jaIRUO9alomv4XTVTh/8lq3TueEQ=";
+        x86_64-linux = "sha256-GC9nSbHoxePde+++1THg75m2P2iAtMq6mfZxm1A9UHA=";
+        aarch64-linux = "sha256-vky3z9zWkC5HDOlkreF0GUpvW73/bqtPw/4WM0MIjkA=";
+        riscv64-linux = "sha256-NAOU3lqTraLYTwbh4tb1+etD4Po6YOKVgSS+dSgfgjE=";
+        aarch64-darwin = "sha256-j5CtpK3SD9itzMxWVbafgDRCnegk9WYQ2dwSk/8yL1E=";
       };
     in
     fetchurl {

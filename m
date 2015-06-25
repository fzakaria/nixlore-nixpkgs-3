From: "Brian Gebala" <brian@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] Formatting.
Date: Thu, 25 Jun 2015 03:50:47 +0000
Message-ID: <8495.patch.5947bbdf4d17@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/5947bbdf4d172c2c7fe0f44be98c57bc121ac2af
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/ai2/nodejs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/ai2/nodejs/default.nix b/pkgs/ai2/nodejs/default.nix
index 23ed8ba26bd3..a755019a2103 100644
--- a/pkgs/ai2/nodejs/default.nix
+++ b/pkgs/ai2/nodejs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, openssl, python, zlib, v8, utillinux, http-parser, pkgconfig, runCommand, which, ...}:
+{ stdenv, fetchurl, openssl, python, zlib, v8, utillinux, http-parser, pkgconfig, runCommand, which, ... }:
 
 let
   dtrace = runCommand "dtrace-native" {} ''

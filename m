From: "Eric Ren" <546296+rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] changed name to pname
Date: Sat, 05 Oct 2019 19:55:18 +0000
Message-ID: <70489.patch.ea89bd2d908c@nixpkgs.nixlore.dev>
In-Reply-To: <70489@nixpkgs.nixlore.dev>
References: <70489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70489/commits/ea89bd2d908c0e762e215d10a1e8516cea53dbdf
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/argbash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/argbash/default.nix b/pkgs/development/tools/misc/argbash/default.nix
index b641e0c7a46f..8a4b136b9c07 100644
--- a/pkgs/development/tools/misc/argbash/default.nix
+++ b/pkgs/development/tools/misc/argbash/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, autoconf }:
 
 stdenv.mkDerivation rec {
-  name = "argbash";
+  pname = "argbash";
 
   version = "2.8.1";
 

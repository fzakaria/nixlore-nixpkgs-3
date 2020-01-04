From: "Ryan Peach" <ryan.peach@keysight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed fetch from github import
Date: Sat, 04 Jan 2020 01:41:06 +0000
Message-ID: <76917.patch.53d27aad82bc@nixpkgs.nixlore.dev>
In-Reply-To: <76917@nixpkgs.nixlore.dev>
References: <76917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76917/commits/53d27aad82bc28fe088b37a63b0571b2c89e1058
X-GitHub-Login: ryanpeach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gpup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/gpup/default.nix b/pkgs/development/tools/gpup/default.nix
index 5c15b33c3193..43e2c8bb0877 100644
--- a/pkgs/development/tools/gpup/default.nix
+++ b/pkgs/development/tools/gpup/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchgit }:
+{ stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
   pname = "gpup";

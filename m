From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gleam: 0.6.0 -> 0.7.0
Date: Mon, 02 Mar 2020 10:12:35 +0000
Message-ID: <81501.patch.4c25d852e6e4@nixpkgs.nixlore.dev>
In-Reply-To: <81501@nixpkgs.nixlore.dev>
References: <81501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81501/commits/4c25d852e6e47db15e1e77cd1cec5872f56f5e84
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gleam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
index c3289242ea5b..9513701f1b56 100644
--- a/pkgs/development/compilers/gleam/default.nix
+++ b/pkgs/development/compilers/gleam/default.nix
@@ -1,4 +1,4 @@
-{pkgs,  stdenv, rustPlatform, fetchFromGitHub, Security }:
+{ stdenv, rustPlatform, fetchFromGitHub, Security }:
 
 rustPlatform.buildRustPackage rec {
   pname = "gleam";

From: "thefenriswolf" <stefan.rohrbacher97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] fix typo
Date: Fri, 15 Nov 2019 11:21:05 +0000
Message-ID: <73452.patch.0c24c5abcaab@nixpkgs.nixlore.dev>
In-Reply-To: <73452@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452/commits/0c24c5abcaab887df53c4b19557bd3a1b7fccffc
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tensorman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
index 15dee7785fa2..24ae71147c2e 100644
--- a/pkgs/tools/misc/tensorman/default.nix
+++ b/pkgs/tools/misc/tensorman/default.nix
@@ -1,4 +1,4 @@
-{ pkgconfig, stdenv, rustPlatform, rustc, cargo, docker, openssl, fetchFromGithub }:
+{ pkgconfig, stdenv, rustPlatform, rustc, cargo, docker, openssl, fetchFromGitHub }:
 
 rustPlatform.buildRustPackage rec {
   pname = "tensorman-${version}";

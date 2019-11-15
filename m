From: "Stefan Rohrbacher" <stefan.rohrbacher97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Update pkgs/tools/misc/tensorman/default.nix
Date: Fri, 15 Nov 2019 11:21:09 +0000
Message-ID: <73452.patch.f751b3cddbc1@nixpkgs.nixlore.dev>
In-Reply-To: <73452@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452/commits/f751b3cddbc18a90de48de600c7d30a725e19efd
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Lassulus <github@lassul.us>
---
 pkgs/tools/misc/tensorman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
index 7580b64366bf..bc7293d7ddc4 100644
--- a/pkgs/tools/misc/tensorman/default.nix
+++ b/pkgs/tools/misc/tensorman/default.nix
@@ -1,7 +1,7 @@
 { pkgconfig, stdenv, rustPlatform, rustc, cargo, docker, openssl, fetchFromGitHub }:
 
 rustPlatform.buildRustPackage rec {
-  pname = "tensorman-${version}";
+  pname = "tensorman";
   version = "0.1.0";
 
  src = fetchFromGitHub {

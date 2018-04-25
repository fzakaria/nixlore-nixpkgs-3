From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] live555: add aarch64-linux entry
Date: Wed, 25 Apr 2018 05:01:16 +0000
Message-ID: <39465.patch.22fb762e1a93@nixpkgs.nixlore.dev>
In-Reply-To: <39465@nixpkgs.nixlore.dev>
References: <39465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39465/commits/22fb762e1a939299ecad27179ca6c5d4013c367e
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes eval
---
 pkgs/development/libraries/live555/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/live555/default.nix b/pkgs/development/libraries/live555/default.nix
index 69c16878fdf5..e0cf3328bac2 100644
--- a/pkgs/development/libraries/live555/default.nix
+++ b/pkgs/development/libraries/live555/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation {
       x86_64-darwin = "macosx";
       i686-linux = "linux";
       x86_64-linux = "linux-64bit";
+      aarch64-linux = "linux-64bit";
     }.${stdenv.system}}
   '';
 

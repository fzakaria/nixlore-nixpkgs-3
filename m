From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipfs-cluster: name -> pname
Date: Tue, 05 Nov 2019 05:54:26 +0000
Message-ID: <72820.patch.87cd9aceee9a@nixpkgs.nixlore.dev>
In-Reply-To: <72820@nixpkgs.nixlore.dev>
References: <72820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72820/commits/87cd9aceee9a232a8cf28e084b4732fc2455da2f
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Franz Pletz <fpletz@fnordicwalking.de>
---
 pkgs/applications/networking/ipfs-cluster/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ipfs-cluster/default.nix b/pkgs/applications/networking/ipfs-cluster/default.nix
index 0938d7e7ab04..76cc393f26a3 100644
--- a/pkgs/applications/networking/ipfs-cluster/default.nix
+++ b/pkgs/applications/networking/ipfs-cluster/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildGoModule, fetchFromGitHub, fetchgx, gx-go }:
 
 buildGoModule rec {
-  name = "ipfs-cluster";
+  pname = "ipfs-cluster";
   version = "0.11.0";
   rev = "v${version}";
 

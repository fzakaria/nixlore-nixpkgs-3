From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add missing rabbits and z180 targets
Date: Sat, 24 Feb 2018 11:10:49 +0000
Message-ID: <35463.patch.6ac27813427f@nixpkgs.nixlore.dev>
In-Reply-To: <35463@nixpkgs.nixlore.dev>
References: <35463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35463/commits/6ac27813427f371f07ac6c2cb0365b86cbfd686b
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sdcc/zsdcc.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/sdcc/zsdcc.nix b/pkgs/development/compilers/sdcc/zsdcc.nix
index 0cac4de9036e..ae4119fc1d45 100644
--- a/pkgs/development/compilers/sdcc/zsdcc.nix
+++ b/pkgs/development/compilers/sdcc/zsdcc.nix
@@ -24,9 +24,6 @@ sdcc.overrideAttrs (oldAttrs: rec {
   # we need only Z80
   configureFlags = [
       "--disable-mcs51-port"
-      "--disable-z180-port"
-      "--disable-r2k-port"
-      "--disable-r3ka-port"
       "--disable-gbz80-port"
       "--disable-tlcs90-port"
       "--disable-ds390-port"

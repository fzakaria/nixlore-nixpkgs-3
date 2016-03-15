From: "Tim Steinbach" <tim.steinbach@exinda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: 2016-02-27 -> 2016-03-11
Date: Tue, 15 Mar 2016 14:34:44 +0000
Message-ID: <13935.patch.344f9672d0b1@nixpkgs.nixlore.dev>
In-Reply-To: <13935@nixpkgs.nixlore.dev>
References: <13935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13935/commits/344f9672d0b1e5c4d2eb834ac98e3d6f13592e19
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oh-my-zsh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/oh-my-zsh/default.nix b/pkgs/shells/oh-my-zsh/default.nix
index 297489fd7fcb..715c5ab767b9 100644
--- a/pkgs/shells/oh-my-zsh/default.nix
+++ b/pkgs/shells/oh-my-zsh/default.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation rec {
   name = "oh-my-zsh-git-${version}";
-  version = "2016-02-27";
+  version = "2016-03-11";
 
   src = fetchgit {
     url = "https://github.com/robbyrussell/oh-my-zsh";
-    rev = "bd6dbd1d9b1fc8a523aaf588492eb3ed4113b49d";
-    sha256 = "0bn3jijxjhrd00mc3biqs7jj6in3ivhr6d02mp4566i2rdp9x2d5";
+    rev = "83cf8dc16f51babbb0193c5b97e568739c1f40de";
+    sha256 = "0lxs7c89c7ib7a1rfsdpc30gxi2q35mapcv2q44rlclv26nikkjv";
   };
 
   phases = "installPhase";

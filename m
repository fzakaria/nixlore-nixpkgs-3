From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nix-prefetch-github: 2.2 -> 2.3
Date: Mon, 02 Sep 2019 12:42:14 +0000
Message-ID: <67944.patch.dc3f69443cd4@nixpkgs.nixlore.dev>
In-Reply-To: <67944@nixpkgs.nixlore.dev>
References: <67944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67944/commits/dc3f69443cd47648ff1ee298f343f85ea037ee8f
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c66428859e2bd56673db95423c813a41d94249b)
---
 pkgs/build-support/nix-prefetch-github/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/nix-prefetch-github/default.nix b/pkgs/build-support/nix-prefetch-github/default.nix
index acc95eaf993f..7de30d573bf3 100644
--- a/pkgs/build-support/nix-prefetch-github/default.nix
+++ b/pkgs/build-support/nix-prefetch-github/default.nix
@@ -5,13 +5,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "nix-prefetch-github";
-  version = "2.2";
+  version = "2.3";
 
   src = fetchFromGitHub {
     owner = "seppeljordan";
     repo = "nix-prefetch-github";
     rev = "v${version}";
-    sha256 = "1m1d1fzacvwprfvhxih1hzr1m0y1jjxiznf8p8b3bi5a41yzvrrl";
+    sha256 = "0b2hgfyxhlqq6lyi5cr98dz6if5kl6b3kq67f2lzfkalydywl1dh";
   };
 
   propagatedBuildInputs = with python3.pkgs; [

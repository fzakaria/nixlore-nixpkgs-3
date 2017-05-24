From: "Jamie Rolfs" <jamie.rolfs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn: 0.23.4 -> 0.24.6
Date: Wed, 24 May 2017 14:55:35 +0000
Message-ID: <26066.patch.1a8779eb34a9@nixpkgs.nixlore.dev>
In-Reply-To: <26066@nixpkgs.nixlore.dev>
References: <26066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26066/commits/1a8779eb34a93c5c7e7f163ae435f18746302d4c
X-GitHub-Login: jrolfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index fd30a179876e..376018c45a46 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "yarn-${version}";
-  version = "0.23.4";
+  version = "0.24.6";
 
   src = fetchzip {
     url = "https://github.com/yarnpkg/yarn/releases/download/v${version}/yarn-v${version}.tar.gz";
-    sha256 = "1jv2fbi10rx6whqn1krn9lrgwpnmzlbfym23m0df4y6k9pfyc9pz";
+    sha256 = "1dxshqmz0im1a09p0x8zx1clkmkgjg3pg1gyl95fzzn6jai3nnrb";
   };
 
   buildInputs = [makeWrapper nodejs];

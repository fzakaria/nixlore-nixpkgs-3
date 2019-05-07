From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] android-file-transfer: fix hash of version 3.8
Date: Tue, 07 May 2019 19:16:23 +0000
Message-ID: <61103.patch.9c46f16eac1b@nixpkgs.nixlore.dev>
In-Reply-To: <61103@nixpkgs.nixlore.dev>
References: <61103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61103/commits/9c46f16eac1bdbeabe39f52cbf563151d8360ff4
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/android-file-transfer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/android-file-transfer/default.nix b/pkgs/tools/filesystems/android-file-transfer/default.nix
index bd3c24281328..015408351fde 100644
--- a/pkgs/tools/filesystems/android-file-transfer/default.nix
+++ b/pkgs/tools/filesystems/android-file-transfer/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "whoozle";
     repo = "android-file-transfer-linux";
     rev = "v${version}";
-    sha256 = "0a388pqc0azgn0wy85wb1mjk3b5zb6vcr58l4warwfzhca400zn0";
+    sha256 = "0sym33a0ccdka2cpzv003n2xniid70z0gkjxx93gd2bajkgs9ggc";
   };
 
   nativeBuildInputs = [ cmake readline pkgconfig ];

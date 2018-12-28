From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mp4v2: add maintainer
Date: Fri, 28 Dec 2018 14:46:34 +0000
Message-ID: <53012.patch.b86a583592b0@nixpkgs.nixlore.dev>
In-Reply-To: <53012@nixpkgs.nixlore.dev>
References: <53012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53012/commits/b86a583592b0fcefd3d6b71670a32ed7fc5a93a2
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add
---
 pkgs/development/libraries/mp4v2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mp4v2/default.nix b/pkgs/development/libraries/mp4v2/default.nix
index f6806861012c..51081f25bf2d 100644
--- a/pkgs/development/libraries/mp4v2/default.nix
+++ b/pkgs/development/libraries/mp4v2/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
       This container format is derived from Apple's QuickTime format.
     '';
     homepage = https://code.google.com/archive/p/mp4v2/;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.Anton-Latukha ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mpl11;
   };

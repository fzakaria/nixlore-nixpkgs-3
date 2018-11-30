From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/libraries/libgpiod/default.nix
Date: Fri, 30 Nov 2018 16:27:46 +0000
Message-ID: <51287.patch.65bfea3f5411@nixpkgs.nixlore.dev>
In-Reply-To: <51287@nixpkgs.nixlore.dev>
References: <51287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51287/commits/65bfea3f5411039eb51f54840bf5f1758202d6a4
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: expipiplus1 <github@sub.monoid.al>
---
 pkgs/development/libraries/libgpiod/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
index 01e3d64552a7..605efceba1ff 100644
--- a/pkgs/development/libraries/libgpiod/default.nix
+++ b/pkgs/development/libraries/libgpiod/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "2018-10-07";
 
   src = fetchgit {
-    url = "git://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git";
+    url = "https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git";
     rev = "4bf402d3a49336eacd33654441d575bd267780b8";
     sha256 = "01f3jzb133z189sxdiz9qiy65p0bjqhynfllidbpxdr0cxkyyc1d";
   };

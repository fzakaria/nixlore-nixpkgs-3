From: "Miao ZhiCheng" <zhicheng.miao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/by-name/ow/owncloud-client6/package.nix
Date: Tue, 22 Dec 2026 11:21:05 +0000
Message-ID: <605954.patch.51fb6f14809b@nixpkgs.nixlore.dev>
In-Reply-To: <605954@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954/commits/51fb6f14809bac3f56d80af8fe6285f4ae405b51
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222112105.1pOzuB4K04lmVdRoqvFKoEC8kEnxyded_r_3zA6Z8uI@z>

Co-authored-by: Ross George <rpgeorg@clemson.edu>
---
 pkgs/by-name/ow/owncloud-client6/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
index 478130edc33e..09792dda4aac 100644
--- a/pkgs/by-name/ow/owncloud-client6/package.nix
+++ b/pkgs/by-name/ow/owncloud-client6/package.nix
@@ -18,7 +18,7 @@
   libinotify-kqueue,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "owncloud-client";
   version = "6.0.3";
 

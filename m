From: "Miao ZhiCheng" <zhicheng.miao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/ow/owncloud-client6/package.nix
Date: Tue, 22 Dec 2026 11:21:07 +0000
Message-ID: <605954.patch.7b0ae6a214c6@nixpkgs.nixlore.dev>
In-Reply-To: <605954@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954/commits/7b0ae6a214c6ab94699c566a56b3a90cf1986583
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <rpgeorg@clemson.edu>
---
 pkgs/by-name/ow/owncloud-client6/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
index 6d1f6c94a60d..c01c3c2e19bf 100644
--- a/pkgs/by-name/ow/owncloud-client6/package.nix
+++ b/pkgs/by-name/ow/owncloud-client6/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "owncloud";
     repo = "client";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RNa3i+Qf/cPE+TvYFt5FjbQcHgep3z/XBzno/EyJ3EQ==";
   };
   strictDeps = true;

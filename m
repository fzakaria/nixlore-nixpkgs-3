From: "Miao ZhiCheng" <zhicheng.miao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/ow/owncloud-client6/package.nix
Date: Tue, 22 Dec 2026 11:21:08 +0000
Message-ID: <605954.patch.9ecf4d5cdf35@nixpkgs.nixlore.dev>
In-Reply-To: <605954@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954/commits/9ecf4d5cdf351d93f39ac34106df7b9df04f7631
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <rpgeorg@clemson.edu>
---
 pkgs/by-name/ow/owncloud-client6/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
index c01c3c2e19bf..10faf50423f3 100644
--- a/pkgs/by-name/ow/owncloud-client6/package.nix
+++ b/pkgs/by-name/ow/owncloud-client6/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
       Use pkgs.owncloud-client if you only connect to oCIS.
     '';
     homepage = "https://owncloud.org";
-    changelog = "https://github.com/owncloud/client/releases/tag/v${version}";
+    changelog = "https://github.com/owncloud/client/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ hellwolf ];
     mainProgram = "owncloud";

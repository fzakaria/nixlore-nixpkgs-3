From: "Miao ZhiCheng" <zhicheng.miao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/ow/owncloud-client6/package.nix
Date: Tue, 22 Dec 2026 11:21:06 +0000
Message-ID: <605954.patch.4e9d6a0d7cae@nixpkgs.nixlore.dev>
In-Reply-To: <605954@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954/commits/4e9d6a0d7cae6759cfdafeb320bd8d88601133dd
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222112106.I2aJ9Rjzrivm07XQIMc3sOPNAIGKcQOsk0f_VscPKEY@z>

Co-authored-by: Ross George <rpgeorg@clemson.edu>
---
 pkgs/by-name/ow/owncloud-client6/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
index 09792dda4aac..6d1f6c94a60d 100644
--- a/pkgs/by-name/ow/owncloud-client6/package.nix
+++ b/pkgs/by-name/ow/owncloud-client6/package.nix
@@ -76,4 +76,4 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "owncloud";
     platforms = lib.platforms.unix;
   };
-}
+})

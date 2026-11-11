From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libunibreak: adopt
Date: Wed, 11 Nov 2026 14:39:09 +0000
Message-ID: <586752.patch.16658093043c@nixpkgs.nixlore.dev>
In-Reply-To: <586752@nixpkgs.nixlore.dev>
References: <586752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586752/commits/16658093043c8f881b5a16d6bc1ca76629806ed5
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libunibreak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libunibreak/package.nix b/pkgs/by-name/li/libunibreak/package.nix
index 9738fa9fc91b..acbde42a6ec8 100644
--- a/pkgs/by-name/li/libunibreak/package.nix
+++ b/pkgs/by-name/li/libunibreak/package.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Implementation of line breaking and word breaking algorithms as in the Unicode standard";
     license = lib.licenses.zlib;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ gaelj ];
   };
 })

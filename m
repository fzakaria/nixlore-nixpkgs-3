From: "Chris Williams" <chilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: change 1compat platform to unix
Date: Sat, 20 Aug 2016 16:09:06 +0000
Message-ID: <17870.patch.602d32534261@nixpkgs.nixlore.dev>
In-Reply-To: <17870@nixpkgs.nixlore.dev>
References: <17870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17870/commits/602d32534261701c16a869ba88270e814286fa18
X-GitHub-Login: chilliams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/1compat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gnupg/1compat.nix b/pkgs/tools/security/gnupg/1compat.nix
index 7ff19c212e83..0fe294e5a117 100644
--- a/pkgs/tools/security/gnupg/1compat.nix
+++ b/pkgs/tools/security/gnupg/1compat.nix
@@ -19,6 +19,6 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }

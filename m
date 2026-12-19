From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] namecoind: remove unnecessary fetchSubmodules
Date: Sat, 19 Dec 2026 23:28:04 +0000
Message-ID: <604850.patch.c561ea72c333@nixpkgs.nixlore.dev>
In-Reply-To: <604850@nixpkgs.nixlore.dev>
References: <604850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604850/commits/c561ea72c333dd22ce516a363b204084ac27e56d
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There no longer is any submodule.
---
 pkgs/by-name/na/namecoind/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index 1f973eaeebfd..773cc6b1dad2 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -29,8 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "namecoin";
     repo = "namecoin-core";
     tag = "nc${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-ty0TTWhzYGfsRk+DAB4+3GsHjvCblzqrW/6pc+8cnls=";
+    hash = "sha256-HuW3vi5uK+WptmzKGF2WI7TnolttAhfVe1ObNQQGMEk=";
   };
 
   patches = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] fasmg: l8vn -> lexx
Date: Fri, 01 Jan 2027 23:55:47 +0000
Message-ID: <610364.patch.2328a38aee1a@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/2328a38aee1a827427b9993e00338dd2ae4211a9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fasmg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fasmg/package.nix b/pkgs/by-name/fa/fasmg/package.nix
index abe45b6ee36a..96882c99643b 100644
--- a/pkgs/by-name/fa/fasmg/package.nix
+++ b/pkgs/by-name/fa/fasmg/package.nix
@@ -17,11 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "fasmg";
-  version = "l8vn";
+  version = "lexx";
 
   src = fetchzip {
     url = "https://flatassembler.net/fasmg.${finalAttrs.version}.zip";
-    sha256 = "sha256-/Izf7w7yofmPp1J85BgWbMLIGC4SGsCqXzhdecOo7CE=";
+    sha256 = "sha256-0V5PgE4YHznp7S8SzrvrHJhIUaHywsVIfaBZgln/fnY=";
     stripRoot = false;
   };
 

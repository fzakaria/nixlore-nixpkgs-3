From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iodine: add comment to patch
Date: Mon, 07 Dec 2026 12:42:27 +0000
Message-ID: <598749.patch.3bedb2cc785b@nixpkgs.nixlore.dev>
In-Reply-To: <598749@nixpkgs.nixlore.dev>
References: <598749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598749/commits/3bedb2cc785b483dea4c517b7210f2e9e1a6dad9
X-GitHub-Login: yarrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207124227.HhMM6YFwTS2ds3WkwmPQqDL4Wvqiz_TV1FoHpAgf4bM@z>

---
 pkgs/by-name/io/iodine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/io/iodine/package.nix b/pkgs/by-name/io/iodine/package.nix
index b30175d0c1e1..4582f3ee321e 100644
--- a/pkgs/by-name/io/iodine/package.nix
+++ b/pkgs/by-name/io/iodine/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Fix tests in the nix sandbox
     (fetchpatch2 {
       url = "https://github.com/yarrick/iodine/commit/82c365fb2d2d0c06b46e97796a00b91b818b5cec.patch";
       hash = "sha256-+Fuwkj/S/UsXHvWeoLHR1J2l6Obj2aopalMvHJCTXiE=";

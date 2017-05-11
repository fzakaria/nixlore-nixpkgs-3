From: "Utku Demir" <utdemir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set clac.meta.platforms to "unix" instead of "linux"
Date: Thu, 11 May 2017 21:33:08 +0000
Message-ID: <25719.patch.aa858b9f2e9c@nixpkgs.nixlore.dev>
In-Reply-To: <25719@nixpkgs.nixlore.dev>
References: <25719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25719/commits/aa858b9f2e9c626d3ee91440d64326977776a6c1
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/clac/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/clac/default.nix b/pkgs/tools/misc/clac/default.nix
index 9fd8711a3d08..48f3b613564f 100644
--- a/pkgs/tools/misc/clac/default.nix
+++ b/pkgs/tools/misc/clac/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     description = "Interactive stack-based calculator";
     license = stdenv.lib.licenses.bsd2;
     maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
     homepage = "https://github.com/soveran/clac";
   };
 }

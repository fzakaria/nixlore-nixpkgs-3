From: =?utf-8?q?Janne_He=C3=9F?= <jannehess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] medio: Properly reference to the package name
Date: Sat, 08 Sep 2018 16:09:54 +0000
Message-ID: <46374.patch.01a24c0d4b68@nixpkgs.nixlore.dev>
In-Reply-To: <46374@nixpkgs.nixlore.dev>
References: <46374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46374/commits/01a24c0d4b685f23a66d9896f29f20de1d508efb
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/medio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/medio/default.nix b/pkgs/data/fonts/medio/default.nix
index 8b484b3b5efd..aa805b6f0825 100644
--- a/pkgs/data/fonts/medio/default.nix
+++ b/pkgs/data/fonts/medio/default.nix
@@ -18,7 +18,7 @@ fetchzip rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = "http://dotcolon.net/font/{pname}/";
+    homepage = "http://dotcolon.net/font/${pname}/";
     description = "Serif font designed by Sora Sagano";
     longDescription = ''
       Medio is a serif font designed by Sora Sagano, based roughly

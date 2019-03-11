From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smenu: relax platform from linux to unix
Date: Mon, 11 Mar 2019 18:26:33 +0000
Message-ID: <57427.patch.a192cf371f71@nixpkgs.nixlore.dev>
In-Reply-To: <57427@nixpkgs.nixlore.dev>
References: <57427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57427/commits/a192cf371f717826c7997edc801c2e2e5d239a38
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/smenu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/smenu/default.nix b/pkgs/tools/misc/smenu/default.nix
index 2b9f83041a42..ae2e15225415 100644
--- a/pkgs/tools/misc/smenu/default.nix
+++ b/pkgs/tools/misc/smenu/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     '';
     license     = licenses.gpl2;
     maintainers = [ maintainers.matthiasbeyer ];
-    platforms   = platforms.linux;
+    platforms   = platforms.unix;
   };
 }
 

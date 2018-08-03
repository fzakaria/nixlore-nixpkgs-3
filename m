From: "snaar" <snaar@snaar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] run-scaled: change platform from linux to unix to match dependencies
Date: Fri, 03 Aug 2018 00:48:57 +0000
Message-ID: <44385.patch.1760405d8c29@nixpkgs.nixlore.dev>
In-Reply-To: <44385@nixpkgs.nixlore.dev>
References: <44385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44385/commits/1760405d8c2956ee4950c99ab01ebdb6873bf83a
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/run-scaled/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/run-scaled/default.nix b/pkgs/tools/X11/run-scaled/default.nix
index 880f04bbc7c1..ea661b0f8c7b 100644
--- a/pkgs/tools/X11/run-scaled/default.nix
+++ b/pkgs/tools/X11/run-scaled/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/kaueraal/run_scaled;
     maintainers = [ maintainers.snaar ];
     license = licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }

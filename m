From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/92] librelp: license is now Apache 2.0
Date: Fri, 18 Dec 2026 20:42:43 +0000
Message-ID: <604396.patch.06031e8276e6@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/06031e8276e6f2193928b44892f769ff942dadd9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rsyslog/librelp/pull/345
https://github.com/rsyslog/librelp/releases/tag/v1.15.0

(cherry picked from commit 4d7f4abbfed3a4ce35dfd17d031e8953b33d7ae8)
---
 pkgs/by-name/li/librelp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librelp/package.nix b/pkgs/by-name/li/librelp/package.nix
index 7749f40067fb..335cef474dfb 100644
--- a/pkgs/by-name/li/librelp/package.nix
+++ b/pkgs/by-name/li/librelp/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Reliable logging library";
     homepage = "https://www.librelp.com/";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
   };
 })

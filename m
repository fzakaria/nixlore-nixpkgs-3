From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/32] msn-pecan: move homepage to github
Date: Tue, 22 Aug 2017 17:58:21 +0000
Message-ID: <28475.patch.5f5603589bdb@nixpkgs.nixlore.dev>
In-Reply-To: <28475@nixpkgs.nixlore.dev>
References: <28475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28475/commits/5f5603589bdbaae25ededfbc003002c0c33d755a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

google code is now unavailable
---
 .../instant-messengers/pidgin-plugins/msn-pecan/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/msn-pecan/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/msn-pecan/default.nix
index 4a86ea9e0682..3b8cdd7a8cc5 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/msn-pecan/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/msn-pecan/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Alternative MSN protocol plug-in for Pidgin IM";
-    homepage = http://code.google.com/p/msn-pecan/;
+    homepage = https://github.com/felipec/msn-pecan;
     platforms = stdenv.lib.platforms.linux;
   };
 

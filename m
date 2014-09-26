From: "Raffael Mancini" <raffael@mancini.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Removed unnecessary and wrong "priority = 10" from default.nix.
Date: Fri, 26 Sep 2014 15:26:00 +0000
Message-ID: <4283.patch.122cfdcecf7f@nixpkgs.nixlore.dev>
In-Reply-To: <4283@nixpkgs.nixlore.dev>
References: <4283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4283/commits/122cfdcecf7f226e4f150c581052c42b10cfb314
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/freewheeling/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/freewheeling/default.nix b/pkgs/applications/audio/freewheeling/default.nix
index 32058aeef133..d682899e9de9 100644
--- a/pkgs/applications/audio/freewheeling/default.nix
+++ b/pkgs/applications/audio/freewheeling/default.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation {
     homepage = "http://freewheeling.sourceforge.net";
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.sepi ];
-    priority = 10;
     platforms = stdenv.lib.platforms.linux;
   };
 }

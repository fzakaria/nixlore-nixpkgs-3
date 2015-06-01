From: "Emil Rangden" <emil.rangden@chas.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add linux to platforms
Date: Mon, 01 Jun 2015 14:17:12 +0000
Message-ID: <8117.patch.ee8ac5198694@nixpkgs.nixlore.dev>
In-Reply-To: <8117@nixpkgs.nixlore.dev>
References: <8117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8117/commits/ee8ac51986949522a51418b5ce650aaf2fe82da0
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/crackxls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/crackxls/default.nix b/pkgs/tools/security/crackxls/default.nix
index ba2bee2ffc2f..c593650dbd45 100644
--- a/pkgs/tools/security/crackxls/default.nix
+++ b/pkgs/tools/security/crackxls/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = https://github.com/GavinSmith0123/crackxls2003/;
     description = "Used to break the encryption on old Microsoft Excel and Microsoft Word files";
-    platforms = platforms.none;
+    platforms = platforms.linux;
     license = licenses.gpl3;
   };
 }

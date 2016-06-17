From: "emosenkis" <eitan@mosenkis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Cantata: update homepage
Date: Fri, 17 Jun 2016 15:06:19 +0000
Message-ID: <16296.patch.bfcb5228c222@nixpkgs.nixlore.dev>
In-Reply-To: <16296@nixpkgs.nixlore.dev>
References: <16296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16296/commits/bfcb5228c2227311187bfe01eaa0727baf4b85b1
X-GitHub-Login: emosenkis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cantata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/cantata/default.nix b/pkgs/applications/audio/cantata/default.nix
index 6906c7bccb5e..f4e1fe8b151c 100644
--- a/pkgs/applications/audio/cantata/default.nix
+++ b/pkgs/applications/audio/cantata/default.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = http://code.google.com/p/cantata/;
+    homepage = https://github.com/cdrummond/cantata;
     description = "A graphical client for MPD";
     license = licenses.gpl3;
 

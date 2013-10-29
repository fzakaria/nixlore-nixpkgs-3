From: =?utf-8?q?Chadda=C3=AF_Fouch=C3=A9?= <chaddai.fouche@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Ooops licences replaced by licenses
Date: Tue, 29 Oct 2013 22:45:43 +0000
Message-ID: <1146.patch.5fe82bafac6f@nixpkgs.nixlore.dev>
In-Reply-To: <1146@nixpkgs.nixlore.dev>
References: <1146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1146/commits/5fe82bafac6f6a674fb45da3ba56953cd03783d4
X-GitHub-Login: Chaddai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/kvirc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/irc/kvirc/default.nix b/pkgs/applications/networking/irc/kvirc/default.nix
index 0cf04a9431a3..f4b451e66e07 100644
--- a/pkgs/applications/networking/irc/kvirc/default.nix
+++ b/pkgs/applications/networking/irc/kvirc/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     description = "Graphic IRC client with Qt";
-    license = licences.gpl3;
+    license = licenses.gpl3;
     homepage = http://www.kvirc.net/;
     platforms   = platforms.linux;
   };

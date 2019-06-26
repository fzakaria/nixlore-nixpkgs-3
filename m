From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] supercollider: change license gpl3Plus -> gpl3
Date: Wed, 26 Jun 2019 13:03:41 +0000
Message-ID: <63812.patch.58a85eb83a60@nixpkgs.nixlore.dev>
In-Reply-To: <63812@nixpkgs.nixlore.dev>
References: <63812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63812/commits/58a85eb83a60189f9b120cf4496531627c107b49
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/supercollider/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 62118dd1c2ba..057375182f53 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     description = "Programming language for real time audio synthesis";
     homepage = http://supercollider.sourceforge.net/;
     maintainers = with maintainers; [ mrmebelman ];
-    license = stdenv.lib.licenses.gpl3Plus;
+    license = licenses.gpl3;
     platforms = [ "x686-linux" "x86_64-linux" ];
   };
 }

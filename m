From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portaudio: fix license
Date: Sun, 07 Jul 2013 10:52:31 +0000
Message-ID: <728.patch.7653b9ff88a2@nixpkgs.nixlore.dev>
In-Reply-To: <728@nixpkgs.nixlore.dev>
References: <728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/728/commits/7653b9ff88a2d0adaa157f2f636c729cf0efac6b
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/portaudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index 36e2e10ee083..34d5bac6adb3 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "Portable cross-platform Audio API";
     homepage    = http://www.portaudio.com/;
     # Not exactly a bsd license, but alike
-    license     = licenses.bsd;
+    license     = licenses.mit;
     maintainers = with maintainers; [ lovek323 ];
     platforms   = platforms.unix;
   };

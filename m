From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! rofi: 1.4.2 -> 1.5.0
Date: Fri, 02 Feb 2018 08:40:35 +0000
Message-ID: <34519.patch.7e5fd98818db@nixpkgs.nixlore.dev>
In-Reply-To: <34519@nixpkgs.nixlore.dev>
References: <34519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34519/commits/7e5fd98818db1fd22e6c7aec195c73ee3b3ad221
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index b265ae8a9bbb..4d198432fcca 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Window switcher, run dialog and dmenu replacement";
-    homepage = https://davedavenport.github.io/rofi;
+    homepage = https://github.com/DaveDavenport/rofi/;
     license = licenses.mit;
     maintainers = with maintainers; [ mbakke garbas ];
     platforms = with platforms; unix;

From: "Marcin Falkiewicz" <avalatron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] change icon name to var
Date: Fri, 13 Feb 2015 19:28:35 +0000
Message-ID: <6332.patch.2df5ece67f4b@nixpkgs.nixlore.dev>
In-Reply-To: <6332@nixpkgs.nixlore.dev>
References: <6332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6332/commits/2df5ece67f4b68bfe21f8165e3584ead60e1fec6
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 20d2ca962a49..c8457427945a 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
   desktopItem = makeDesktopItem {
     name = browserName;
     exec = browserName + " %U";
-    icon = "$out/icons/${browserName}.png";
+    icon = browserName;
     comment = "";
     desktopName = desktopName;
     genericName = "Web Browser";

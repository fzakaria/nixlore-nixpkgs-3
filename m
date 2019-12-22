From: "Ivar" <41924494+IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] Put homepage in quotes
Date: Sun, 22 Dec 2019 17:04:49 +0000
Message-ID: <76180.patch.443c06b5dacb@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/443c06b5dacb431da68be4fae188377464ef8a74
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/misc/drivers/xp-pen-g430/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
index 1375266e406d..ab18f52dbf49 100644
--- a/pkgs/misc/drivers/xp-pen-g430/default.nix
+++ b/pkgs/misc/drivers/xp-pen-g430/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = https://www.xp-pen.com/download-46.html;
+    homepage = "https://www.xp-pen.com/download-46.html";
     description = "Driver for the XP-PEN G430 drawing tablet";
     license = licenses.unfree;
     platforms = platforms.linux;

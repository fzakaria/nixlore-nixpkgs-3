From: "Roger Qiu" <roger.qiu@matrix.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/dracut/default.nix
Date: Fri, 17 Jan 2020 05:16:34 +0000
Message-ID: <77868.patch.d617657371f2@nixpkgs.nixlore.dev>
In-Reply-To: <77868@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868/commits/d617657371f2d5b77721dd1d2bfb383a0fadce0d
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/os-specific/linux/dracut/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
index 7e56d13a51cc..7e22c1c4e4bf 100644
--- a/pkgs/os-specific/linux/dracut/default.nix
+++ b/pkgs/os-specific/linux/dracut/default.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
   '';
   meta = with lib; {
     description = "dracut is an event driven initramfs infrastructure";
-    homepage = https://dracut.wiki.kernel.org;
+    homepage = "https://dracut.wiki.kernel.org";
     license = licenses.gpl2;
     maintainers = with maintainers; [ cmcdragonkai ];
     platforms = platforms.linux;

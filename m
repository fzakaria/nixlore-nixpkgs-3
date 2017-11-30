From: "Yell0w Ghost" <34014106+yellowgh0st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xfce.xfdesktop: fix #12832 gtk 2.24.31 regression
Date: Thu, 30 Nov 2017 13:17:44 +0000
Message-ID: <32204.patch.78e55d5e2b3d@nixpkgs.nixlore.dev>
In-Reply-To: <32204@nixpkgs.nixlore.dev>
References: <32204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32204/commits/78e55d5e2b3df5adf1697f4360bb997c5974a57a
X-GitHub-Login: yellowgh0st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/xfdesktop.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfdesktop.nix b/pkgs/desktops/xfce/core/xfdesktop.nix
index f84bb40426f8..91e6361d8ad0 100644
--- a/pkgs/desktops/xfce/core/xfdesktop.nix
+++ b/pkgs/desktops/xfce/core/xfdesktop.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
   patches =
     [
       (fetchurl {
-      url = https://git.xfce.org/users/eric/xfdesktop/patch/?id=cc311b61b82b7510a3a6cb0952d3a331e3551e05;
-      sha256 = "0wil8533v0hag5b6vn5qjx7nlw9h643idzbkjdxd910483la94vz";})
+      url = https://git.xfce.org/xfce/xfdesktop/patch?id=157f5b55cfc3629d595ef38984278de5915aac27;
+      sha256 = "07yvhci0yccbxnqymh2cf49j8yc0jsw147mnjzw9iy4kghj2rqxj";})
     ];
 
   enableParallelBuilding = true;

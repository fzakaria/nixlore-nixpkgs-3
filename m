From: "MGregoire" <gregoire@martinache.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunar-archive-plugin: 0.3.1 -> 0.4
Date: Sun, 02 Dec 2018 13:26:22 +0000
Message-ID: <51387.patch.3c16a2044150@nixpkgs.nixlore.dev>
In-Reply-To: <51387@nixpkgs.nixlore.dev>
References: <51387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51387/commits/3c16a2044150c838c642bc1b947edfb71edd4e81
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/thunar-plugins/archive/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix b/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
index ea3a0f084439..9322bb09fd5e 100644
--- a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
+++ b/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
@@ -7,15 +7,15 @@
 
 stdenv.mkDerivation rec {
   p_name  = "thunar-archive-plugin";
-  ver_maj = "0.3";
-  ver_min = "1";
+  ver_maj = "0.4";
+  ver_min = "0";
   name = "${p_name}-${ver_maj}.${ver_min}";
 
   src = fetchFromGitHub {
     owner = "xfce-mirror";
     repo = p_name;
-    rev = "72b23eefc348bee31e06a04f968e430bc7dfa51e";
-    sha256 = "0l8715x23qmk0jkywiza3qx0xxmafxi4grp7p82kkc5df5ccs8kx";
+    rev = "b63862f03a041c2467c18dc8828f3a63a2d00328";
+    sha256 = "1793zicm00fail4iknliwy2b668j239ndxhc9hy6jarvdyp08h38";
   };
 
   nativeBuildInputs = [ pkgconfig ];

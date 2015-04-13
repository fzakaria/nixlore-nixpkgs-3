From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] Plasma 5.2.2: Update source package for muon. The original 5.2.2 version has been replaced with 5.2.2-1.
Date: Mon, 13 Apr 2015 16:26:27 +0000
Message-ID: <7363.patch.bd368b75303a@nixpkgs.nixlore.dev>
In-Reply-To: <7363@nixpkgs.nixlore.dev>
References: <7363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7363/commits/bd368b75303a4219d854db3e67b6c25ea50cb304
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.2/manifest.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/plasma-5.2/manifest.nix b/pkgs/desktops/plasma-5.2/manifest.nix
index 3a2dcebbc616..4a0161770c8d 100644
--- a/pkgs/desktops/plasma-5.2/manifest.nix
+++ b/pkgs/desktops/plasma-5.2/manifest.nix
@@ -137,12 +137,12 @@
     };
   }
   {
-    name = stdenv.lib.nameFromURL "muon-5.2.2.tar.xz" ".tar";
-    store = "/nix/store/x1lkv4pra7zd0gxqshvfk7fd6p52phgd-muon-5.2.2.tar.xz";
+    name = stdenv.lib.nameFromURL "muon-5.2.2-1.tar.xz" ".tar";
+    store = "/nix/store/kxgn4px54mw23g6zjafxx091vpx5vvw7-muon-5.2.2-1.tar.xz";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.2.2/muon-5.2.2.tar.xz";
-      sha256 = "1p4mamqd3xayffm6h40z5k5s24cda92vdagp916wzgzvqq9rxrl2";
-      name = "muon-5.2.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.2.2/muon-5.2.2-1.tar.xz";
+      sha256 = "0nq0wi0fx69mrvc6aah8xvakjwsvx87ykfrarb0pd1cidjz7k698";
+      name = "muon-5.2.2-1.tar.xz";
     };
   }
   {

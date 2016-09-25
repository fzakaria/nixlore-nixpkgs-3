From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eog: 3.20.3 -> 3.20.4
Date: Sun, 25 Sep 2016 07:27:56 +0000
Message-ID: <18944.patch.4ff99251a103@nixpkgs.nixlore.dev>
In-Reply-To: <18944@nixpkgs.nixlore.dev>
References: <18944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18944/commits/4ff99251a103e7ded9d0c9c60733bf3c02cfdd20
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously version number did not match with source
---
 pkgs/desktops/gnome-3/3.20/core/eog/src.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.20/core/eog/src.nix b/pkgs/desktops/gnome-3/3.20/core/eog/src.nix
index f3995e6bc2c6..d6962861e5cf 100644
--- a/pkgs/desktops/gnome-3/3.20/core/eog/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/eog/src.nix
@@ -4,7 +4,7 @@ fetchurl: {
   name = "eog-3.20.4";
 
   src = fetchurl {
-    url = mirror://gnome/sources/eog/3.20/eog-3.20.3.tar.xz;
-    sha256 = "09ic1ndvl31jnlsmigd5dgdv262ybq61ik0xh35kmvgcklw8qc0n";
+    url = mirror://gnome/sources/eog/3.20/eog-3.20.4.tar.xz;
+    sha256 = "1qsv3brhi8l8fr22nd3d0fwq5xhwspqw0bammhkkq3ga0z6791wn";
   };
 }

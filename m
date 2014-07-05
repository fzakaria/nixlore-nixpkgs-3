From: "_1126" <mail@elfsechsundzwanzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clutter-gtk-0.10.8: fixed typo.
Date: Sat, 05 Jul 2014 10:14:41 +0000
Message-ID: <3185.patch.4938f6a7eb35@nixpkgs.nixlore.dev>
In-Reply-To: <3185@nixpkgs.nixlore.dev>
References: <3185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3185/commits/4938f6a7eb3553e90a08ddbe9ce954e625477d25
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/clutter-gtk/0.10.8.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/clutter-gtk/0.10.8.nix b/pkgs/development/libraries/clutter-gtk/0.10.8.nix
index e4f6f1a9116f..3e1961f905cd 100644
--- a/pkgs/development/libraries/clutter-gtk/0.10.8.nix
+++ b/pkgs/development/libraries/clutter-gtk/0.10.8.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   name = "clutter-gtk-0.10.8";
 
   src = fetchurl {
-    src = "mirror://gnome/sources/clutter-gtk/0.10/${name}.tar.bz2";
+    url = "mirror://gnome/sources/clutter-gtk/0.10/${name}.tar.bz2";
     sha256 = "7867f951568871d9f68cbe8a3644fd53d2138f725b7ba61ffc0053eb64e80814";
   };
 

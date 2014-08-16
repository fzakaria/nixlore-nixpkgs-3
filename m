From: "NOTtheMessiah" <brian.cohen.88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update default.nix
Date: Sat, 16 Aug 2014 01:45:09 +0000
Message-ID: <3620.patch.9e6d1da34b01@nixpkgs.nixlore.dev>
In-Reply-To: <3620@nixpkgs.nixlore.dev>
References: <3620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3620/commits/9e6d1da34b012465c0af0429ca8d5e784fcb007b
X-GitHub-Login: NOTtheMessiah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gcolor2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/gcolor2/default.nix b/pkgs/applications/graphics/gcolor2/default.nix
index 673cf626a544..0af750ec989e 100644
--- a/pkgs/applications/graphics/gcolor2/default.nix
+++ b/pkgs/applications/graphics/gcolor2/default.nix
@@ -25,5 +25,7 @@ buildInputs = [ gtk perl perlXMLParser pkgconfig ];
   meta = {
     description = "Simple GTK+2 color selector";
     homepage = http://gcolor2.sourceforge.net/;
+    license = stdenv.lib.licenses.gpl2Plus;
+    maintainers = with stdenv.lib.maintainers; [ notthemessiah ];
   };
 }

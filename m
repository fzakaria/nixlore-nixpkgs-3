From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] guile-gnome: remove taktoa and amiloradovsky from maintainers and add vyp
Date: Wed, 27 Sep 2017 10:33:17 +0000
Message-ID: <29836.patch.dd3a4bd77690@nixpkgs.nixlore.dev>
In-Reply-To: <29836@nixpkgs.nixlore.dev>
References: <29836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29836/commits/dd3a4bd7769000f4f0dadd04de7394556bd6b489
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See discussion in [1].

[1]: https://github.com/NixOS/nixpkgs/pull/29732
---
 pkgs/development/guile-modules/guile-gnome/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/guile-modules/guile-gnome/default.nix b/pkgs/development/guile-modules/guile-gnome/default.nix
index aae44e2f6d84..45fdafa9852d 100644
--- a/pkgs/development/guile-modules/guile-gnome/default.nix
+++ b/pkgs/development/guile-modules/guile-gnome/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
 
     license = licenses.gpl2Plus;
 
-    maintainers = with maintainers; [ taktoa amiloradovsky ];
+    maintainers = with maintainers; [ vyp ];
     platforms = with platforms; linux;
   };
 }

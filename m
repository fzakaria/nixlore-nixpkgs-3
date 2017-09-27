From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gwrap: switch maintainer from taktoa to vyp
Date: Wed, 27 Sep 2017 10:33:21 +0000
Message-ID: <29836.patch.11e911b61f36@nixpkgs.nixlore.dev>
In-Reply-To: <29836@nixpkgs.nixlore.dev>
References: <29836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29836/commits/11e911b61f36e140a1892526c708e43689215e37
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/guile/g-wrap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/guile/g-wrap/default.nix b/pkgs/development/tools/guile/g-wrap/default.nix
index 313e089bf104..7839f9e48a28 100644
--- a/pkgs/development/tools/guile/g-wrap/default.nix
+++ b/pkgs/development/tools/guile/g-wrap/default.nix
@@ -29,7 +29,7 @@ in stdenv.mkDerivation {
     '';
     homepage = "http://www.nongnu.org/g-wrap/";
     license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ taktoa ];
+    maintainers = with maintainers; [ vyp ];
     platforms = platforms.linux;
   };
 }

From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] guile-lint: add vyp as maintainer
Date: Wed, 27 Sep 2017 13:53:39 +0000
Message-ID: <29850.patch.3748013d2267@nixpkgs.nixlore.dev>
In-Reply-To: <29850@nixpkgs.nixlore.dev>
References: <29850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29850/commits/3748013d226764ef974f2ec8cf6eadc15d5d1f22
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/guile/guile-lint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/guile/guile-lint/default.nix b/pkgs/development/tools/guile/guile-lint/default.nix
index 219c1a40194f..91a7f73434e8 100644
--- a/pkgs/development/tools/guile/guile-lint/default.nix
+++ b/pkgs/development/tools/guile/guile-lint/default.nix
@@ -27,6 +27,7 @@ in stdenv.mkDerivation {
     description = "Checks syntax and semantics in a Guile program or module";
     homepage = "https://user42.tuxfamily.org/guile-lint/index.html";
     license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ vyp ];
     platforms = platforms.all;
   };
 }

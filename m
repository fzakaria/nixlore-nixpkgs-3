From: "Kosyrev Serge" <_deepfire@feelingofgreen.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-htmlize: fix url -- see http://fly.srk.fer.hr/
Date: Wed, 24 Aug 2016 10:11:43 +0000
Message-ID: <17955.patch.15fe98d1f52e@nixpkgs.nixlore.dev>
In-Reply-To: <17955@nixpkgs.nixlore.dev>
References: <17955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17955/commits/15fe98d1f52e91c6e85e9c3e522d416a585d0075
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-generated.nix
index d2a0c4fb276c..4d30f717b5ad 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-generated.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-generated.nix
@@ -30747,7 +30747,7 @@
         pname = "htmlize";
         version = "20130207.1202";
         src = fetchgit {
-          url = "http://fly.srk.fer.hr/~hniksic/emacs/htmlize.git";
+          url = "https://github.com/abo-abo/htmlize/";
           rev = "aa6e2f6dba6fdfa200c7c55efe29ff63380eac8f";
           sha256 = "1vkqxgirc82vc44g7xhhr041arf93yirjin3h144kjyfkgkplnkp";
         };
@@ -66994,4 +66994,4 @@
           license = lib.licenses.free;
         };
       }) {};
-  }
\ No newline at end of file
+  }

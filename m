From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ssh-client-config: 2026.8.20 -> 2026.12.24
Date: Sat, 05 Sep 2026 10:52:59 +0000
Message-ID: <560158.patch.f1218b615fd4@nixpkgs.nixlore.dev>
In-Reply-To: <560158@nixpkgs.nixlore.dev>
References: <560158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560158/commits/f1218b615fd4cca975214a5697836601715fa7af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a198f1213dd..7ab65488f4fb 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2947,9 +2947,9 @@
   };
 
   ssh-client-config = rec {
-    version = "2026.8.20";
+    version = "2026.12.24";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-uwiDL2Rc2kW7TiRqtjmAocceLJOFT/9yDtR4c1IU7PI=";
+    hash = "sha256-dnzhFtNoPhw68u2YXP2FuDg5WvEHAK9IwCt2djDTteY=";
     meta.license = lib.licenses.cc0;
   };
 

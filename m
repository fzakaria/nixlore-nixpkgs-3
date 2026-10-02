From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-sitter-grammars.tree-sitter-kambr: init at 0.8.0
Date: Fri, 02 Oct 2026 02:46:17 +0000
Message-ID: <569269.patch.f8b75d96f90b@nixpkgs.nixlore.dev>
In-Reply-To: <569269@nixpkgs.nixlore.dev>
References: <569269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569269/commits/f8b75d96f90bd9f1df4a3f68e0067b4342cc750e
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tree-sitter/grammars/grammar-sources.nix        | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a198f1213dd..277436d438ff 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1584,6 +1584,16 @@
     };
   };
 
+  kambr = {
+    version = "0.8.0";
+    url = "github:overyonder/tree-sitter-kambr";
+    hash = "sha256-0GhxCAquvm2OYzp47FhdccsaM/bz3bbV3mfLwtnt4AY=";
+    meta = {
+      license = lib.licenses.unfreeRedistributable; # MIT-SLOP
+      maintainers = with lib.maintainers; [ kaistarkk ];
+    };
+  };
+
   kcl = {
     version = "0.0.2";
     url = "github:KittyCAD/tree-sitter-kcl";

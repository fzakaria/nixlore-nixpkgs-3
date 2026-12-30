From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-hcl: 1.2.0 -> 2.0.0
Date: Wed, 30 Dec 2026 13:28:57 +0000
Message-ID: <609429.patch.6e5586638876@nixpkgs.nixlore.dev>
In-Reply-To: <609429@nixpkgs.nixlore.dev>
References: <609429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609429/commits/6e5586638876fbd410a4cfb8cbbeed7525a9156d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 6f9d0f9a6f90..eabf88776e45 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1248,9 +1248,9 @@
   };
 
   hcl = {
-    version = "1.2.0";
+    version = "2.0.0";
     url = "github:tree-sitter-grammars/tree-sitter-hcl";
-    hash = "sha256-Kq0KtkF6xtZcN2s8KzYGyguJH2iOTlA2WRytZ+KGTUE=";
+    hash = "sha256-MsV1A83ZlLYmTMTSu7gu3/K3qMuVBJHnagRvPLyu2PE=";
     meta = {
       license = lib.licenses.asl20;
     };

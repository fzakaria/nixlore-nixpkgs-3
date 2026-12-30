From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-yaml: 0.7.2 -> 0.8.0
Date: Wed, 30 Dec 2026 13:28:42 +0000
Message-ID: <609428.patch.aeb80e0754a5@nixpkgs.nixlore.dev>
In-Reply-To: <609428@nixpkgs.nixlore.dev>
References: <609428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609428/commits/aeb80e0754a5e22330e38c9cd37d51822f28b4fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 6f9d0f9a6f90..19ae747b9fc9 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3625,9 +3625,9 @@
   };
 
   yaml = {
-    version = "0.7.2";
+    version = "0.8.0";
     url = "github:tree-sitter-grammars/tree-sitter-yaml";
-    hash = "sha256-BX6TOfAZLW+0h2TNsgsLC9K2lfirraCWlBN2vCKiXQ4=";
+    hash = "sha256-4/ZuAhn4YOHCGWfT3q8WIv4pAFUzoJqi1sErCkIPa40=";
     meta = {
       license = lib.licenses.mit;
     };

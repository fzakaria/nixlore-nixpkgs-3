From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-vcl: 0.4.1 -> 0.5.0
Date: Thu, 31 Dec 2026 16:05:18 +0000
Message-ID: <609880.patch.1ee8078e2b24@nixpkgs.nixlore.dev>
In-Reply-To: <609880@nixpkgs.nixlore.dev>
References: <609880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609880/commits/1ee8078e2b24f5613b2feaa1bb605f0f0e7f9c0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index f47e8b8673cc..368abe54891f 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3388,9 +3388,9 @@
   };
 
   vcl = rec {
-    version = "0.4.1";
+    version = "0.5.0";
     url = "github:ntsk/tree-sitter-vcl?ref=v${version}";
-    hash = "sha256-KnEB2iLjw8wIXAsDPVg+w+YEI/UzlgSftPUMpS6hQEQ=";
+    hash = "sha256-cJ44SX7vtjDVG02Itghp6CpMuTwR8a/JlkTLxrFnk4c=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [

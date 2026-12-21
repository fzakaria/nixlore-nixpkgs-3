From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] xepub: 1.0.8 -> 1.0.9
Date: Mon, 21 Dec 2026 21:34:38 +0000
Message-ID: <605724.patch.5c3c0e9f027f@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/5c3c0e9f027fd38e4328fdb6d023a4b67158e825
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/xepub/compare/1.0.8...1.0.9
---
 pkgs/by-name/xe/xepub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xepub/package.nix b/pkgs/by-name/xe/xepub/package.nix
index 48e0393efb92..06c2eb358cd6 100644
--- a/pkgs/by-name/xe/xepub/package.nix
+++ b/pkgs/by-name/xe/xepub/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xepub";
-  version = "1.0.8";
+  version = "1.0.9";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "xepub";
     tag = finalAttrs.version;
-    hash = "sha256-X80QAR6+JQzxuzcCQO1YKVZJastGZMvaExYsOcdwcvI=";
+    hash = "sha256-YLPndEW+rHB6hn8M5tfGGP0QlD3jVOPbEBJLK9KaUXE=";
   };
 
   strictDeps = true;

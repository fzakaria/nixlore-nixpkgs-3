From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] vimPlugins.zk-nvim: 0.5.4 -> 0.5.5
Date: Thu, 17 Dec 2026 10:39:45 +0000
Message-ID: <603633.patch.ea0a525a20d0@nixpkgs.nixlore.dev>
In-Reply-To: <603633@nixpkgs.nixlore.dev>
References: <603633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603633/commits/ea0a525a20d06c0ae1ada2c511ecb434588ca230
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zk-org/zk-nvim/releases/tag/v0.5.5
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 7b57aae0c0b7..4ed64ba7c084 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -26502,12 +26502,12 @@ final: prev: {
 
   zk-nvim = buildVimPlugin {
     pname = "zk-nvim";
-    version = "0.5.4";
+    version = "0.5.5";
     src = fetchFromGitHub {
       owner = "zk-org";
       repo = "zk-nvim";
-      tag = "v0.5.4";
-      hash = "sha256-UBYkpYssmXVDCRUoMdtwH6GXQPbyGcEUv4FcciBGNkw=";
+      tag = "v0.5.5";
+      hash = "sha256-B3vvLrXgxc4zR7rnpaNmNaOuy6HsU0Z++0y5YhtvpLA=";
     };
     meta.homepage = "https://github.com/zk-org/zk-nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";

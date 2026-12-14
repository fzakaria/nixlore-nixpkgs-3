From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] vimPlugins.atlas-nvim: 0.8.20 -> 0.9.0
Date: Mon, 14 Dec 2026 17:15:54 +0000
Message-ID: <602402.patch.48a6cb0ee91c@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/48a6cb0ee91c35459bbf9d6362e86bad7a03de64
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/emrearmagan/atlas.nvim/releases/tag/0.9.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5f7891853c40..675404fe1586 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1289,12 +1289,12 @@ final: prev: {
 
   atlas-nvim = buildVimPlugin {
     pname = "atlas.nvim";
-    version = "0.8.20";
+    version = "0.9.0";
     src = fetchFromGitHub {
       owner = "emrearmagan";
       repo = "atlas.nvim";
-      tag = "0.8.20";
-      hash = "sha256-4wdiYzz4QsRpKYaK8Afqoq6PpPRWgVlbkg5rrrzFrMM=";
+      tag = "0.9.0";
+      hash = "sha256-G5eHOi0DOyMjvGK2czJmU1zFnuKhOJ0oWTVU3/0KgS8=";
     };
     meta.homepage = "https://github.com/emrearmagan/atlas.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";

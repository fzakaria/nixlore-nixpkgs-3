From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 28 Dec 2026 11:33:17 +0000
Message-ID: <608427.patch.e196edf8949d@nixpkgs.nixlore.dev>
In-Reply-To: <608427@nixpkgs.nixlore.dev>
References: <608427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608427/commits/e196edf8949d6bef89bf0673e62d6e0e8d8e2a18
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 66 +++++++++----------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 697ae29ec61f..1fb0d0910c46 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -268,12 +268,12 @@
     };
     c_sharp = buildGrammar {
       language = "c_sharp";
-      version = "0.0.0+rev=v0.25.0";
+      version = "0.0.0+rev=v0.25.1";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-c-sharp";
-        tag = "v0.25.0";
-        hash = "sha256-9uLuI5EwUSyMRPqpyGUkqSIS5OkNZLXYQ3+6v3W+5/s=";
+        tag = "v0.25.1";
+        hash = "sha256-CANK7Ofumqc1EnY0LsSo2+zcXby5EaQG4QQysh8uG1c=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-c-sharp";
     };
@@ -411,12 +411,12 @@
     };
     cpp = buildGrammar {
       language = "cpp";
-      version = "0.0.0+rev=c009222";
+      version = "0.0.0+rev=70095df";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-cpp";
-        rev = "c009222808634c1014f82438d4883753516a2c24";
-        hash = "sha256-SYAs+SgXB+gBpdmyW1r6rZUalZUz45fwE+zbHk1EIFk=";
+        rev = "70095df84e82f9d022ed884aaf6d002dca0cc11d";
+        hash = "sha256-lxQcJ8oFsoMaUY01FO0AL474Zin6kDFYqg9Yx3zSy+0=";
       };
       passthru.requires = [
         "c"
@@ -610,12 +610,12 @@
     };
     earthfile = buildGrammar {
       language = "earthfile";
-      version = "0.0.0+rev=19724a9";
+      version = "0.0.0+rev=64ab242";
       src = fetchFromGitHub {
         owner = "glehmann";
         repo = "tree-sitter-earthfile";
-        rev = "19724a996d344665aac0a3901badb2e278796bf7";
-        hash = "sha256-9q6lA1s28ra7BLqvTRU8DrjIq1XChoyKTCdwLveAO+s=";
+        rev = "64ab242bda32567a0107ecce6408eab0f77718fb";
+        hash = "sha256-ksbVtoigG/4zZmqYbb97Ze3+Zm6aqcZ99LVK5R8YvtQ=";
       };
       meta.homepage = "https://github.com/glehmann/tree-sitter-earthfile";
     };
@@ -1152,12 +1152,12 @@
     };
     graphql = buildGrammar {
       language = "graphql";
-      version = "0.0.0+rev=b1d368c";
+      version = "0.0.0+rev=53ca05c";
       src = fetchFromGitHub {
         owner = "joowani";
         repo = "tree-sitter-graphql";
-        rev = "b1d368c339806d971818a4ca2099763a6c561f56";
-        hash = "sha256-mKvA8SHjsvNwkb4GEgCSKCERy40HW728wwTwtxqboFw=";
+        rev = "53ca05c707af1d1d01185452378006881815a203";
+        hash = "sha256-Ym276/2j8K/385sI8n31E6uoPbhJCCan5nqgcjxu73A=";
       };
       meta.homepage = "https://github.com/joowani/tree-sitter-graphql";
     };
@@ -1588,12 +1588,12 @@
     };
     julia = buildGrammar {
       language = "julia";
-      version = "0.0.0+rev=31529b0";
+      version = "0.0.0+rev=6a23d82";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-julia";
-        rev = "31529b006385d81b3860c342cfee39764d7d0be1";
-        hash = "sha256-bJu9ibsGCb+ssfuFIVNfyw2tXikyXGOhuIv/R6bQqzM=";
+        rev = "6a23d82eed30a608be3092a3097f0cb9ea7c8ffb";
+        hash = "sha256-TiOKId3kJqE5UrF97Xv0V5fp4tqgxGotSSam4hgCoyo=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-julia";
@@ -1722,12 +1722,12 @@
     };
     lean = buildGrammar {
       language = "lean";
-      version = "0.0.0+rev=06f4927";
+      version = "0.0.0+rev=17e58e0";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-lean";
-        rev = "06f4927650edd3e0794fda28f659537fdfd3a2b5";
-        hash = "sha256-JjQ6UATMfDdiso0VNX+GoXTf4k8kxc011+oCHrbI+aY=";
+        rev = "17e58e074025be2404e262a3cc83964f446955a2";
+        hash = "sha256-OkSoY5s0GNNsZg89ues3D+dFIGBE7eC48QiIDSo+gqg=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-lean";
     };
@@ -1895,12 +1895,12 @@
     };
     matlab = buildGrammar {
       language = "matlab";
-      version = "0.0.0+rev=04fc94a";
+      version = "0.0.0+rev=057bdcc";
       src = fetchFromGitHub {
         owner = "acristoffers";
         repo = "tree-sitter-matlab";
-        rev = "04fc94a9e317dc012e209b9370ec753e69c89834";
-        hash = "sha256-KPta8R4EejyjUS5xCdPlrm/rXx2Mv7Keu9W/FkdrnA4=";
+        rev = "057bdcc339a102c17e6fe33573e098fa46ffd49e";
+        hash = "sha256-wKIxsoxjanKDZY3kETznKUSL2dC9ckfNof5dnb8sRFQ=";
       };
       meta.homepage = "https://github.com/acristoffers/tree-sitter-matlab";
     };
@@ -2174,12 +2174,12 @@
     };
     php = buildGrammar {
       language = "php";
-      version = "0.0.0+rev=v0.25.2";
+      version = "0.0.0+rev=v0.26.0";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        tag = "v0.25.2";
-        hash = "sha256-gHEWu+kN6gGJSl15R04NBo4XFaBplIPytmL06YyPRh0=";
+        tag = "v0.26.0";
+        hash = "sha256-vpVxN7NvZLVPoG9V4kBvCAIiQLp5gJWiV9RGUSrazKA=";
       };
       location = "php";
       passthru.requires = [
@@ -2189,12 +2189,12 @@
     };
     php_only = buildGrammar {
       language = "php_only";
-      version = "0.0.0+rev=v0.25.2";
+      version = "0.0.0+rev=v0.26.0";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        tag = "v0.25.2";
-        hash = "sha256-gHEWu+kN6gGJSl15R04NBo4XFaBplIPytmL06YyPRh0=";
+        tag = "v0.26.0";
+        hash = "sha256-vpVxN7NvZLVPoG9V4kBvCAIiQLp5gJWiV9RGUSrazKA=";
       };
       location = "php_only";
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-php";
@@ -2591,12 +2591,12 @@
     };
     rescript = buildGrammar {
       language = "rescript";
-      version = "0.0.0+rev=d93f5cb";
+      version = "0.0.0+rev=d23cd68";
       src = fetchFromGitHub {
         owner = "rescript-lang";
         repo = "tree-sitter-rescript";
-        rev = "d93f5cb4187bc233e8d76d2b19f4a2fe3084bce7";
-        hash = "sha256-x6LJFhPOouSvGKHtq+UlXWHOnxOTgtYOwxoBfvpCPKE=";
+        rev = "d23cd687d509a5f8adeda8207bae71f704da7c5b";
+        hash = "sha256-H2umyM4dyJDRnOiCoilEr6PSjPus43eYbPDtdDEv3dM=";
       };
       meta.homepage = "https://github.com/rescript-lang/tree-sitter-rescript";
     };
@@ -3460,12 +3460,12 @@
     };
     vimdoc = buildGrammar {
       language = "vimdoc";
-      version = "0.0.0+rev=cf5f037";
+      version = "0.0.0+rev=b2d85c1";
       src = fetchFromGitHub {
         owner = "neovim";
         repo = "tree-sitter-vimdoc";
-        rev = "cf5f03718e699c0e37e4f26a4417fb744c714ba2";
-        hash = "sha256-6W+nXb8EMJ+xELUkMwJlcO4UpenRZxapF7jpxV+ymN4=";
+        rev = "b2d85c1f9d6a756d1d594c49f20cf1a6ee0da03a";
+        hash = "sha256-/nTXlr7ETPvTKbdyFO9Mg2S6GEQ9rHEQEySXA8EB8g0=";
       };
       meta.homepage = "https://github.com/neovim/tree-sitter-vimdoc";
     };

From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] vimPlugins.vim-lsp-settings: 0.0.1-unstable-2026-12-11 -> 0.0.2
Date: Thu, 17 Dec 2026 10:39:43 +0000
Message-ID: <603633.patch.553c8c5b63e8@nixpkgs.nixlore.dev>
In-Reply-To: <603633@nixpkgs.nixlore.dev>
References: <603633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603633/commits/553c8c5b63e81b5121063a19a8833d68dcbc19e0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mattn/vim-lsp-settings/releases/tag/v0.0.2
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 47cd15f56e41..4dc4680f3f8f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -22596,12 +22596,12 @@ final: prev: {
 
   vim-lsp-settings = buildVimPlugin {
     pname = "vim-lsp-settings";
-    version = "0.0.1-unstable-2026-12-11";
+    version = "0.0.2";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "vim-lsp-settings";
-      rev = "ed332e0fcf5ccd4bc19cae133bc268cbe4125b73";
-      hash = "sha256-gPBredHQ2AEXOji/oJevefc1ncCXoE0gm1FT3LTvn+M=";
+      tag = "v0.0.2";
+      hash = "sha256-u1BgpcF4jSA0lFUaSSf01MQj9b5VUQdej39OmTLRno0=";
     };
     meta.homepage = "https://github.com/mattn/vim-lsp-settings/";
     meta.license = getLicenseFromSpdxId "MIT";

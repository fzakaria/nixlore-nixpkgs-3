From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] vimPlugins.vim-test: 3.9.0 -> 3.10.0
Date: Thu, 17 Dec 2026 10:39:44 +0000
Message-ID: <603633.patch.fb8f0d4c99af@nixpkgs.nixlore.dev>
In-Reply-To: <603633@nixpkgs.nixlore.dev>
References: <603633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603633/commits/fb8f0d4c99af869cfa1a4ba7dbac722db7afceb3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vim-test/vim-test/tree/v3.10.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 4dc4680f3f8f..7b57aae0c0b7 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -24722,12 +24722,12 @@ final: prev: {
 
   vim-test = buildVimPlugin {
     pname = "vim-test";
-    version = "3.9.0";
+    version = "3.10.0";
     src = fetchFromGitHub {
       owner = "vim-test";
       repo = "vim-test";
-      tag = "v3.9.0";
-      hash = "sha256-yFlEt58iQbi6Q+qCJC8VeSHJdbizkTxM1XcQdizQX3Q=";
+      tag = "v3.10.0";
+      hash = "sha256-5fJijNzzrPgWfwBSKOdc3TG9s4Y76W/twMb0gaT1Azs=";
     };
     meta.homepage = "https://github.com/vim-test/vim-test/";
     meta.license = getLicenseFromSpdxId "MIT";

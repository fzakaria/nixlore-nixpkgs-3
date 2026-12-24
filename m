From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] vimPlugins.vim-test: 3.10.0 -> 3.11.0
Date: Thu, 24 Dec 2026 10:41:57 +0000
Message-ID: <606850.patch.25730fe5464e@nixpkgs.nixlore.dev>
In-Reply-To: <606850@nixpkgs.nixlore.dev>
References: <606850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606850/commits/25730fe5464e2fb9fd4ca2bab7fe6ea025636ed3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vim-test/vim-test/tree/v3.11.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c7da7d4c0faf..e6f0f6f2f1b4 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -24722,12 +24722,12 @@ final: prev: {
 
   vim-test = buildVimPlugin {
     pname = "vim-test";
-    version = "3.10.0";
+    version = "3.11.0";
     src = fetchFromGitHub {
       owner = "vim-test";
       repo = "vim-test";
-      tag = "v3.10.0";
-      hash = "sha256-5fJijNzzrPgWfwBSKOdc3TG9s4Y76W/twMb0gaT1Azs=";
+      tag = "v3.11.0";
+      hash = "sha256-HhOsddvlUZWv4gMYWn263CmemLHQxqG8ovmlH2xxBZY=";
     };
     meta.homepage = "https://github.com/vim-test/vim-test/";
     meta.license = getLicenseFromSpdxId "MIT";

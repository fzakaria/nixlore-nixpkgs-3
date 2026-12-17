From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] vimPlugins.copilot-lua: 3.2.10 -> 3.2.11
Date: Thu, 17 Dec 2026 10:39:40 +0000
Message-ID: <603633.patch.5ab0387944d3@nixpkgs.nixlore.dev>
In-Reply-To: <603633@nixpkgs.nixlore.dev>
References: <603633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603633/commits/5ab0387944d300391154287fba5a368de8e81ca7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zbirenbaum/copilot.lua/releases/tag/v3.2.11
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 112a5a1514f7..b5e9177e10d8 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4186,12 +4186,12 @@ final: prev: {
 
   copilot-lua = buildVimPlugin {
     pname = "copilot.lua";
-    version = "3.2.10";
+    version = "3.2.11";
     src = fetchFromGitHub {
       owner = "zbirenbaum";
       repo = "copilot.lua";
-      tag = "v3.2.10";
-      hash = "sha256-RP2xSC8j1sYH9P6MX0YKje+3DnKXc7mH+/CZ2bi+5/k=";
+      tag = "v3.2.11";
+      hash = "sha256-Mth7rIC4TbZx+oPaCsBu1zdEzUDynCoMBPOcW+fAhLs=";
     };
     meta.homepage = "https://github.com/zbirenbaum/copilot.lua/";
     meta.license = getLicenseFromSpdxId "MIT";

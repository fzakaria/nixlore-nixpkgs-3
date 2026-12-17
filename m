From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] vimPlugins.onedark-nvim: 1.3.0 -> 1.4.0
Date: Thu, 17 Dec 2026 10:39:42 +0000
Message-ID: <603633.patch.c288926709f8@nixpkgs.nixlore.dev>
In-Reply-To: <603633@nixpkgs.nixlore.dev>
References: <603633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603633/commits/c288926709f8d9997affd56640e01bf5e0985a77
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/navarasu/onedark.nvim/releases/tag/v1.4.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0f646f5bb407..47cd15f56e41 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14603,12 +14603,12 @@ final: prev: {
 
   onedark-nvim = buildVimPlugin {
     pname = "onedark.nvim";
-    version = "1.3.0";
+    version = "1.4.0";
     src = fetchFromGitHub {
       owner = "navarasu";
       repo = "onedark.nvim";
-      tag = "v1.3.0";
-      hash = "sha256-ifhbh8n/dKfwdMNvc5prPDdLjJZadfp1BGLw1/YQgrc=";
+      tag = "v1.4.0";
+      hash = "sha256-FkRffGEUbqsvePzJmppKJuhqkJO6nPh6zheZbgfbwI0=";
     };
     meta.homepage = "https://github.com/navarasu/onedark.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";

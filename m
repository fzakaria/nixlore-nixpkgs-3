From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] vimPlugins.csvview-nvim: 1.3.0-unstable-2026-12-07 -> 1.4.0
Date: Mon, 14 Dec 2026 17:15:59 +0000
Message-ID: <602402.patch.3be75fea4f9d@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/3be75fea4f9d55c4be7faede9c0449654aa2b04b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hat0uma/csvview.nvim/releases/tag/v1.4.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 41a63dfb627d..dfb8d68f7b5a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4396,11 +4396,11 @@ final: prev: {
 
   csvview-nvim = buildVimPlugin {
     pname = "csvview.nvim";
-    version = "1.3.0-unstable-2026-12-07";
+    version = "1.4.0";
     src = fetchFromGitHub {
       owner = "hat0uma";
       repo = "csvview.nvim";
-      rev = "41b68cfa41ba587cce9dba48c047f4ca0befa02d";
+      tag = "v1.4.0";
       hash = "sha256-abDGPZi4oMg9bUNxdm497esen4E9NhAktcYUUM9z5Gk=";
     };
     meta.homepage = "https://github.com/hat0uma/csvview.nvim/";

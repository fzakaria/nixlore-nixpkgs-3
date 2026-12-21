From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/54] vimPlugins.mini-jump: 0.18.0 -> 0.19.0
Date: Mon, 21 Dec 2026 11:44:35 +0000
Message-ID: <605465.patch.1a34b88658a4@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/1a34b88658a4f2dbed65400c387dfdde8465af09
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nvim-mini/mini.jump/tree/v0.19.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f2a4b252e585..6b04982fbfec 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10422,12 +10422,12 @@ final: prev: {
 
   mini-jump = buildVimPlugin {
     pname = "mini.jump";
-    version = "0.18.0";
+    version = "0.19.0";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.jump";
-      tag = "v0.18.0";
-      hash = "sha256-AsrwzaOsh+c3BtN4knD6FvLvQl0JwQ8kPi6c/8KZGSw=";
+      tag = "v0.19.0";
+      hash = "sha256-8ddon8gFA44Jg0Z3SE/DKVKvhCPgSxpoeIWTDRbBU9w=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.jump/";
     meta.license = getLicenseFromSpdxId "MIT";

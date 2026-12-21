From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/54] vimPlugins.mini-starter: 0.18.0 -> 0.19.0
Date: Mon, 21 Dec 2026 11:44:49 +0000
Message-ID: <605465.patch.470a9f8e0eb7@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/470a9f8e0eb7ff078089b6d935d8c449963113e3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nvim-mini/mini.starter/tree/v0.19.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 74683deff9d1..1cb0347d9d3c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10618,12 +10618,12 @@ final: prev: {
 
   mini-starter = buildVimPlugin {
     pname = "mini.starter";
-    version = "0.18.0";
+    version = "0.19.0";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.starter";
-      tag = "v0.18.0";
-      hash = "sha256-4oaQrsp5f2NqxiiMEzHel0U/onctfnbCBKVTJqhQUPM=";
+      tag = "v0.19.0";
+      hash = "sha256-JARQqcWYEQpGfXci1lsE6oQoKQkEQ3qhTHNcvdKw8GE=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.starter/";
     meta.license = getLicenseFromSpdxId "MIT";

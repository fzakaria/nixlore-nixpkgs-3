From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/54] vimPlugins.mini-completion: 0.18.0 -> 0.19.0
Date: Mon, 21 Dec 2026 11:44:21 +0000
Message-ID: <605465.patch.fd928336144a@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/fd928336144a74f80ca5d062c44aa660dd42e2a2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nvim-mini/mini.completion/tree/v0.19.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c69229a69e52..c79cfddaac97 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10226,12 +10226,12 @@ final: prev: {
 
   mini-completion = buildVimPlugin {
     pname = "mini.completion";
-    version = "0.18.0";
+    version = "0.19.0";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.completion";
-      tag = "v0.18.0";
-      hash = "sha256-GD6s5qDvKrGk3qM+rk5L8fp7SmvhfKrZO+B6h7cwpAg=";
+      tag = "v0.19.0";
+      hash = "sha256-NZUCKYFahKNJT7/0q9DxDRy1erEMzsQBrrlsaUoSskU=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.completion/";
     meta.license = getLicenseFromSpdxId "MIT";

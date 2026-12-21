From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/54] vimPlugins.mcphub-nvim: 6.2.0-unstable-2026-01-18 -> 7.2.3
Date: Mon, 21 Dec 2026 11:44:09 +0000
Message-ID: <605465.patch.97ea8a0f4520@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/97ea8a0f452099805144789f61ef00ea4f9c1c5c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ravitemer/mcphub.nvim/releases/tag/v7.2.3
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2823fc1bf6f7..07bca0b9a8ca 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -9946,12 +9946,12 @@ final: prev: {
 
   mcphub-nvim = buildVimPlugin {
     pname = "mcphub.nvim";
-    version = "6.2.0-unstable-2026-01-18";
+    version = "7.2.3";
     src = fetchFromGitHub {
       owner = "ravitemer";
       repo = "mcphub.nvim";
-      rev = "7cd5db330f41b7bae02b2d6202218a061c3ebc1f";
-      hash = "sha256-g9tPvjThz6EUk7zcY7lL+YH4lrT4x3FJ6jrNMHA8PAE=";
+      tag = "v7.2.3";
+      hash = "sha256-aos2L5zyoX0MhrMH9TjG/J4ULKZFoWHMXRsNZ+p0SYU=";
     };
     meta.homepage = "https://github.com/ravitemer/mcphub.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";

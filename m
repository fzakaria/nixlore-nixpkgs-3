From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] vimPlugins.promise-async: 1.0.0-unstable-2024-08-04 -> 2.0.0
Date: Mon, 28 Dec 2026 11:33:14 +0000
Message-ID: <608427.patch.622954d6c44e@nixpkgs.nixlore.dev>
In-Reply-To: <608427@nixpkgs.nixlore.dev>
References: <608427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608427/commits/622954d6c44e05b3766662fed978be2604d01155
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kevinhwang91/promise-async/releases/tag/v2.0.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 3f42432c5412..0d3556cbf50f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15473,12 +15473,12 @@ final: prev: {
 
   promise-async = buildVimPlugin {
     pname = "promise-async";
-    version = "1.0.0-unstable-2024-08-04";
+    version = "2.0.0";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "promise-async";
-      rev = "119e8961014c9bfaf1487bf3c2a393d254f337e2";
-      hash = "sha256-9eM66brPjiFlY64vmBetRYrKnpDyN7+/URMm4GsGimA=";
+      tag = "v2.0.0";
+      hash = "sha256-dUVO3Nt4JXbcv9udBcoOA/fEdEj9+HTyOy7DXks4lkw=";
     };
     meta.homepage = "https://github.com/kevinhwang91/promise-async/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";

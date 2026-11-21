From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] immich-public-proxy: 4.2.0 -> 4.3.1
Date: Sat, 21 Nov 2026 12:31:43 +0000
Message-ID: <591265.patch.a18bbbe5bae8@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/a18bbbe5bae8ba0b1c0dbcdeee66e61887f56bb4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-public-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/immich-public-proxy/package.nix b/pkgs/by-name/im/immich-public-proxy/package.nix
index f2fc898d783e..bfc0190d17b9 100644
--- a/pkgs/by-name/im/immich-public-proxy/package.nix
+++ b/pkgs/by-name/im/immich-public-proxy/package.nix
@@ -9,15 +9,15 @@
 }:
 buildNpmPackage rec {
   pname = "immich-public-proxy";
-  version = "4.2.0";
+  version = "4.3.1";
   src = fetchFromGitHub {
     owner = "alangrainger";
     repo = "immich-public-proxy";
     tag = "v${version}";
-    hash = "sha256-T146Sco4D82bWOM+xt+HRMUbjZVWpMWWupHzoj+tLiQ=";
+    hash = "sha256-e6fzJsWNSwQakc0Vfnk0VrMqC5dXbHdshNGXcBIc16M=";
   };
 
-  npmDepsHash = "sha256-P9md3D8Lyya1U+YR8OulguzxGt5+wr9fIpNKnZTeXQA=";
+  npmDepsHash = "sha256-eLfGCFHLPURpS3Cv+WffSUDO9ebzUWvNWGWDiInrYbQ=";
 
   nativeBuildInputs = [ makeWrapper ];
 

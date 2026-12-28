From: "Sha1rholder" <main@sha1.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deepseek-harness-desktop: 0.4.0-rc.1 -> 0.4.0-rc.2
Date: Mon, 28 Dec 2026 20:30:13 +0000
Message-ID: <608649.patch.cc19926e0570@nixpkgs.nixlore.dev>
In-Reply-To: <608649@nixpkgs.nixlore.dev>
References: <608649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608649/commits/cc19926e05705040e6cbbb1170556b8c6f2188c1
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: openai codex gpt-6.3-astra
---
 pkgs/by-name/de/deepseek-harness-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness-desktop/package.nix b/pkgs/by-name/de/deepseek-harness-desktop/package.nix
index e2ebc1cb5033..ba5137ea6a91 100644
--- a/pkgs/by-name/de/deepseek-harness-desktop/package.nix
+++ b/pkgs/by-name/de/deepseek-harness-desktop/package.nix
@@ -73,11 +73,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness-desktop";
-  version = "0.4.0-rc.1";
+  version = "0.4.0-rc.2";
 
   src = fetchurl {
     url = "https://download.deepseek.com/dsh-desk/bin/linux-x64/stable/deepseek-harness-${finalAttrs.version}-linux-x86_64.AppImage";
-    hash = "sha256-5BQ6lXbTMbATuGtxtWakrHP4+utwXkJebxBZOIIjJPY=";
+    hash = "sha256-Er1cYKOTscvg/KoqOc4Y5KwKgs4FJLM3SPtmLuBki0s=";
   };
 
   appimageContents = appimageTools.extract {

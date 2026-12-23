From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tideways-cli: 1.4.0 -> 1.4.2
Date: Wed, 23 Dec 2026 16:47:41 +0000
Message-ID: <606542.patch.4de583269af5@nixpkgs.nixlore.dev>
In-Reply-To: <606542@nixpkgs.nixlore.dev>
References: <606542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606542/commits/4de583269af5b368772a80a4b23080e245c8eb76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223164741.Y2JKTy9XDZLQBAcbz5lfyLmMimOPSqz4OBugEvY4-ls@z>

---
 pkgs/by-name/ti/tideways-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tideways-cli/package.nix b/pkgs/by-name/ti/tideways-cli/package.nix
index 5d6a625cbc3f..248b2ca8efc5 100644
--- a/pkgs/by-name/ti/tideways-cli/package.nix
+++ b/pkgs/by-name/ti/tideways-cli/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tideways-cli";
-  version = "1.4.0";
+  version = "1.4.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -44,15 +44,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${finalAttrs.version}/tideways-cli_linux_amd64-${finalAttrs.version}.tar.gz";
-        hash = "sha256-w6mbpsnKOq2FXUzVpXBqQzq2LFNlHzsPFf6jWb/uKnY=";
+        hash = "sha256-mkX0ZrK9K/6EIJuVn0LuEzbnk3ngTTU2FJ2K04bq0nY=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${finalAttrs.version}/tideways-cli_linux_arm64-${finalAttrs.version}.tar.gz";
-        hash = "sha256-ozUMdEF8j/4EI9x8ilJnmoavf78q6Lz1A5Y5ZUgFB2o=";
+        hash = "sha256-ASGFDAwSRJYTRD0UTkFYpdllm2BHt/0cjyXBKW8RuWk=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${finalAttrs.version}/tideways-cli_macos_arm64-${finalAttrs.version}.tar.gz";
-        hash = "sha256-YvMeja2tJl5NhOWv/wPXks4S1ViJ+JpH1lT3Ro6j3Wc=";
+        hash = "sha256-24JQZxhm/GVIiyyE/SuCFfngIcrHhHbjs/LVRBjQuXY=";
       };
     };
 

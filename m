From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] treewide: switch to pnpm_11_latest
Date: Thu, 24 Dec 2026 15:59:03 +0000
Message-ID: <606962.patch.7b99a51d8785@nixpkgs.nixlore.dev>
In-Reply-To: <606962@nixpkgs.nixlore.dev>
References: <606962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606962/commits/7b99a51d8785aa6ebcd40ccd8a647bc44dae3f8d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ag/agent-browser/package.nix              |  4 ++--
 pkgs/by-name/ao/aonsoku/package.nix                    |  6 +++---
 pkgs/by-name/as/astro-language-server/package.nix      |  4 ++--
 pkgs/by-name/au/autobrr/package.nix                    |  4 ++--
 pkgs/by-name/ba/backrest/package.nix                   |  4 ++--
 pkgs/by-name/ba/basedpyright/package.nix               |  6 +++---
 pkgs/by-name/bi/bichon/package.nix                     |  4 ++--
 pkgs/by-name/bo/bookorbit/package.nix                  |  4 ++--
 pkgs/by-name/ch/chiri/package.nix                      |  4 ++--
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix          |  6 +++---
 pkgs/by-name/co/codex-security/package.nix             |  6 +++---
 pkgs/by-name/de/deadlock-mod-manager/package.nix       |  8 ++++----
 pkgs/by-name/de/deepseek-harness/package.nix           |  8 ++++----
 pkgs/by-name/de/deltachat-desktop/package.nix          |  6 +++---
 pkgs/by-name/el/element-call/package.nix               |  4 ++--
 pkgs/by-name/el/elk/package.nix                        |  4 ++--
 pkgs/by-name/em/emmet-language-server/package.nix      |  4 ++--
 pkgs/by-name/eq/equicord/package.nix                   |  6 +++---
 pkgs/by-name/es/esphome-device-builder/frontend.nix    |  4 ++--
 pkgs/by-name/ex/excalidraw-cli/package.nix             |  6 +++---
 pkgs/by-name/fe/feishin/package.nix                    |  4 ++--
 pkgs/by-name/fi/firecrawl-cli/package.nix              |  6 +++---
 pkgs/by-name/fi/firecrawl-mcp/package.nix              |  6 +++---
 pkgs/by-name/fm/fmd-server/package.nix                 |  6 +++---
 pkgs/by-name/fr/freetube/package.nix                   |  4 ++--
 pkgs/by-name/fr/froide/package.nix                     |  4 ++--
 pkgs/by-name/gh/ghost-cli/package.nix                  |  6 +++---
 pkgs/by-name/gi/gitea/package.nix                      |  6 +++---
 pkgs/by-name/gi/gitify/package.nix                     |  4 ++--
 pkgs/by-name/he/helixnotes/package.nix                 |  6 +++---
 pkgs/by-name/im/immich/package.nix                     |  4 ++--
 pkgs/by-name/it/it-tools/package.nix                   |  6 +++---
 pkgs/by-name/ka/karakeep/package.nix                   |  6 +++---
 pkgs/by-name/ka/katex/package.nix                      |  4 ++--
 pkgs/by-name/ku/kulala-fmt/package.nix                 |  6 +++---
 pkgs/by-name/le/lemmy-ui/package.nix                   |  6 +++---
 pkgs/by-name/le/lessc/package.nix                      |  6 +++---
 .../ma/matrix-authentication-service/package.nix       |  4 ++--
 pkgs/by-name/ma/matrix-hookshot/package.nix            |  4 ++--
 pkgs/by-name/me/memos/package.nix                      |  4 ++--
 pkgs/by-name/mu/murmure/package.nix                    |  4 ++--
 pkgs/by-name/n8/n8n/package.nix                        |  6 +++---
 pkgs/by-name/ne/netbird/package.nix                    |  6 +++---
 pkgs/by-name/ne/nezha-theme-user/package.nix           |  4 ++--
 pkgs/by-name/ni/ni/package.nix                         |  4 ++--
 pkgs/by-name/ob/obsidian-headless/package.nix          |  4 ++--
 pkgs/by-name/op/openclaw/package.nix                   |  4 ++--
 pkgs/by-name/op/opencloud/generic.nix                  | 10 +++++-----
 pkgs/by-name/op/openlist/frontend.nix                  |  4 ++--
 pkgs/by-name/ox/oxlint/package.nix                     |  4 ++--
 pkgs/by-name/pa/papra/package.nix                      |  4 ++--
 pkgs/by-name/pg/pgrok/package.nix                      |  6 +++---
 pkgs/by-name/po/pocket-id/package.nix                  |  6 +++---
 pkgs/by-name/po/porn-vault/package.nix                 |  4 ++--
 .../by-name/pr/prettier-plugin-tailwindcss/package.nix |  4 ++--
 pkgs/by-name/pr/prettier/package.nix                   |  4 ++--
 pkgs/by-name/pr/prisma_7/package.nix                   |  6 +++---
 pkgs/by-name/pr/prometheus/package.nix                 |  6 +++---
 pkgs/by-name/py/pyright/package.nix                    |  6 +++---
 pkgs/by-name/qw/qwen-code/package.nix                  |  4 ++--
 pkgs/by-name/r2/r2modman/package.nix                   |  4 ++--
 pkgs/by-name/ra/rayburst/package.nix                   |  4 ++--
 pkgs/by-name/re/readest/package.nix                    |  6 +++---
 pkgs/by-name/re/renovate/package.nix                   |  4 ++--
 pkgs/by-name/rm/rmfakecloud/package.nix                |  6 +++---
 pkgs/by-name/ru/rustfs/package.nix                     |  4 ++--
 pkgs/by-name/si/signal-desktop/package.nix             |  4 ++--
 pkgs/by-name/si/sing-box-dashboard/package.nix         |  4 ++--
 pkgs/by-name/si/siyuan/package.nix                     |  4 ++--
 pkgs/by-name/sk/sketchybar-app-font/package.nix        |  6 +++---
 pkgs/by-name/so/sone/package.nix                       |  4 ++--
 pkgs/by-name/sp/sparkle/package.nix                    |  4 ++--
 pkgs/by-name/sq/sql-formatter/package.nix              |  4 ++--
 pkgs/by-name/st/stoat-desktop/package.nix              |  6 +++---
 pkgs/by-name/st/stylelint-lsp/package.nix              |  4 ++--
 pkgs/by-name/su/sub-store-frontend/package.nix         |  4 ++--
 pkgs/by-name/su/sub-store/package.nix                  |  4 ++--
 pkgs/by-name/sv/svgo/package.nix                       |  4 ++--
 pkgs/by-name/sy/synchrony/package.nix                  |  6 +++---
 pkgs/by-name/ta/tabby-agent/package.nix                |  6 +++---
 pkgs/by-name/ta/taler-wallet-core/package.nix          |  4 ++--
 pkgs/by-name/ta/taze/package.nix                       |  6 +++---
 pkgs/by-name/ti/tinyauth/package.nix                   |  6 +++---
 pkgs/by-name/tr/trailbase/package.nix                  |  4 ++--
 pkgs/by-name/tr/tranquil-pds-frontend/package.nix      |  4 ++--
 pkgs/by-name/tt/ttnn-visualizer/package.nix            |  6 +++---
 pkgs/by-name/up/upbrr/package.nix                      |  4 ++--
 pkgs/by-name/vt/vtsls/package.nix                      |  4 ++--
 pkgs/by-name/vu/vue-language-server/package.nix        |  4 ++--
 pkgs/by-name/wa/waypaper-engine/package.nix            |  4 ++--
 pkgs/by-name/wo/wox/plugin-host-nodejs.nix             |  6 +++---
 pkgs/by-name/yo/your_spotify/client.nix                |  4 ++--
 pkgs/by-name/yo/your_spotify/package.nix               |  6 +++---
 .../python-modules/django-filingcabinet/default.nix    |  4 ++--
 .../python-modules/optuna-dashboard/default.nix        |  4 ++--
 .../ansible-language-server/default.nix                |  6 +++---
 .../atomic-calendar-revive/package.nix                 |  4 ++--
 .../weather-forecast-card/package.nix                  |  4 ++--
 98 files changed, 240 insertions(+), 240 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index 3e5b5a871df0..fee8f58d3598 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   rustPlatform,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   coreutils,
   darwin,
@@ -15,7 +15,7 @@
   writableTmpDirAsHomeHook,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agent-browser";
diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
index 0e1c030b7a75..daf1cbc0e6d1 100644
--- a/pkgs/by-name/ao/aonsoku/package.nix
+++ b/pkgs/by-name/ao/aonsoku/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeWrapper,
@@ -31,14 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-YV3ZpXBSX9EEDUfWmk1aNbwGQI+5zNQ3eoXvNg7k0yQ=";
   };
 
   nativeBuildInputs = [
     nodejs
-    pnpm_11
+    pnpm_11_latest
     pnpmConfigHook
     makeWrapper
     electron
diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
index 5999b63bb708..de96c7af1f01 100644
--- a/pkgs/by-name/as/astro-language-server/package.nix
+++ b/pkgs/by-name/as/astro-language-server/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
@@ -10,7 +10,7 @@
   fetchpatch2,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "astro-language-server";
diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index d1bdeff8e5b0..56cc5bc27cfd 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -8,13 +8,13 @@
   nodejs-slim_24,
   pnpmBuildHook,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   stdenvNoCC,
   versionCheckHook,
 }:
 let
   nodejs-slim = nodejs-slim_24;
-  pnpm = pnpm_11.override { inherit nodejs-slim; };
+  pnpm = pnpm_11_latest.override { inherit nodejs-slim; };
 in
 buildGoModule (finalAttrs: {
   pname = "autobrr";
diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 1a602270f8d0..7ca4baf92d16 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -7,7 +7,7 @@
   lib,
   libredirect,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   restic,
@@ -19,7 +19,7 @@
   _experimental-update-script-combinators,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   pname = "backrest";
   version = "1.15.1";
diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index 8d4bfea7ec24..c3ede1b2087e 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -5,7 +5,7 @@
   stdenv,
   clang_20,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   fetchPnpmDeps,
   makeWrapper,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 5;
     hash = "sha256-/81bd9hAeNQweWk8UOTDZHewbCT55Sa2GbYGYYvMR5c=";
   };
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     nodejs
-    pnpm_11
+    pnpm_11_latest
     pnpmConfigHook
     makeWrapper
     docify
diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
index a64e3125aa0c..81b5eec5a265 100644
--- a/pkgs/by-name/bi/bichon/package.nix
+++ b/pkgs/by-name/bi/bichon/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   fetchPnpmDeps,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   nodejs,
   aws-lc,
@@ -14,7 +14,7 @@
   nix-update-script,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bichon";
diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index da961b31c1a9..988c9d04fcc8 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   ffmpeg,
@@ -12,7 +12,7 @@
   nixosTests,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bookorbit";
diff --git a/pkgs/by-name/ch/chiri/package.nix b/pkgs/by-name/ch/chiri/package.nix
index 1c3fafdbfaa7..b5cca18dca3f 100644
--- a/pkgs/by-name/ch/chiri/package.nix
+++ b/pkgs/by-name/ch/chiri/package.nix
@@ -9,7 +9,7 @@
   cargo-tauri,
   nodejs_26,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pkg-config,
   makeBinaryWrapper,
@@ -24,7 +24,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chiri";
diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 6959e7394111..ba57713d1dad 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -14,7 +14,7 @@
   moreutils,
   nodejs,
   pkg-config,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
 
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage {
       version
       src
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = pnpm-hash;
   };
@@ -94,7 +94,7 @@ rustPlatform.buildRustPackage {
     nodejs
     pkg-config
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/co/codex-security/package.nix b/pkgs/by-name/co/codex-security/package.nix
index 06f85f59a1d4..4d584f70e4bc 100644
--- a/pkgs/by-name/co/codex-security/package.nix
+++ b/pkgs/by-name/co/codex-security/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchurl,
   fetchPnpmDeps,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs,
   pnpmConfigHook,
   makeWrapper,
@@ -55,14 +55,14 @@ stdenv.mkDerivation (finalAttrs: {
       src
       sourceRoot
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-7gu3a76l+5XgIbpjr2NFt5Wcp/+LRjUNAaxZ0cW8T8c=";
   };
 
   nativeBuildInputs = [
     nodejs
-    pnpm_11
+    pnpm_11_latest
     pnpmConfigHook
     makeWrapper
   ]
diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index 1411d8e1682f..be9eaf92344f 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -7,7 +7,7 @@
   cargo-tauri,
   cef-binary,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   pkg-config,
@@ -113,7 +113,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.cargoSetupHook
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     pkg-config
     protobuf
     wrapGAppsHook3
@@ -167,7 +167,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       version
       src
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     sourceRoot = "source";
     hash = "sha256-qgT14GNFoBCNMOIUWkmcuTYyMJ2nPtpuZ/+VNB2YwC8=";
@@ -212,7 +212,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   }
   // lib.optionalAttrs withCef {
     # Makes tauri-cli skip its npm/Rust version check, as when run via pnpm upstream
-    npm_config_user_agent = "pnpm/${pnpm_11.version} npm/? node/v${nodejs.version} linux x64";
+    npm_config_user_agent = "pnpm/${pnpm_11_latest.version} npm/? node/v${nodejs.version} linux x64";
     CEF_PATH = "${cefDist}";
   };
 
diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index cedce8e48151..a8b8ce2cdf5c 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -7,7 +7,7 @@
   fetchPnpmDeps,
   makeBinaryWrapper,
   nodejs_24,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmBuildHook,
   pnpmConfigHook,
   runCommand,
@@ -17,7 +17,7 @@
 
 let
   runtimePath = lib.makeBinPath (
-    [ pnpm_11 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
+    [ pnpm_11_latest ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
   );
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-md84fDBaEnqdQxlsTpaGTkGWWH1dLUGwlSp0EJ+aOA4=";
   };
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs_24
     pnpmConfigHook
     pnpmBuildHook
-    pnpm_11
+    pnpm_11_latest
     makeBinaryWrapper
   ];
 
diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 27cd327d8fd9..208f598dce4a 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -8,7 +8,7 @@
   makeWrapper,
   nodejs,
   pkg-config,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-hWv0PnU/4qM3/u1XkCSNHu77+pgIOkx9L/f9U8e5Ugw=";
   };
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     pkg-config
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 57a2022cfbb2..38a5c5a70951 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   fetchPnpmDeps,
   nodejs,
@@ -10,7 +10,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   # Separately build matrix-js-sdk, as upstream expects to 'pnpm i && pnpm build' in the dependency's directory
   # Keep this in sync with upstream locked version (likely a stable release, but not always latest)
diff --git a/pkgs/by-name/el/elk/package.nix b/pkgs/by-name/el/elk/package.nix
index b1b9d670a37e..f19e88b32493 100644
--- a/pkgs/by-name/el/elk/package.nix
+++ b/pkgs/by-name/el/elk/package.nix
@@ -3,7 +3,7 @@
   nix-update-script,
   lib,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   stdenvNoCC,
@@ -12,7 +12,7 @@
   nixosTests,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "elk";
diff --git a/pkgs/by-name/em/emmet-language-server/package.nix b/pkgs/by-name/em/emmet-language-server/package.nix
index 875afde70bfa..79f282809565 100644
--- a/pkgs/by-name/em/emmet-language-server/package.nix
+++ b/pkgs/by-name/em/emmet-language-server/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   nodejs-slim,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
@@ -12,7 +12,7 @@
   emmet-language-server,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "emmet-language-server";
diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
index b4064446f04e..caa33c537300 100644
--- a/pkgs/by-name/eq/equicord/package.nix
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -3,7 +3,7 @@
   git,
   lib,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   stdenv,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-rFxPEG/BvWUnI+nu1IAZAJxye6MRkoOGS9Afj2ksRK0=";
   };
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     git
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   env = {
diff --git a/pkgs/by-name/es/esphome-device-builder/frontend.nix b/pkgs/by-name/es/esphome-device-builder/frontend.nix
index cd9809e63628..d9f802e286d0 100644
--- a/pkgs/by-name/es/esphome-device-builder/frontend.nix
+++ b/pkgs/by-name/es/esphome-device-builder/frontend.nix
@@ -4,13 +4,13 @@
   nodejs,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   pyprojectVersionPatchHook,
   setuptools,
   meta,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildPythonPackage (finalAttrs: {
   pname = "esphome-device-builder-frontend";
diff --git a/pkgs/by-name/ex/excalidraw-cli/package.nix b/pkgs/by-name/ex/excalidraw-cli/package.nix
index 6b2e56b5d32f..e83d83674ec0 100644
--- a/pkgs/by-name/ex/excalidraw-cli/package.nix
+++ b/pkgs/by-name/ex/excalidraw-cli/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmBuildHook,
   pnpmConfigHook,
   npmHooks,
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-74UpK2waLl5bAt3SS8vcT/35sDZtRUhR0U9xtF9t9Wc=";
   };
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     nodejs
     pnpmConfigHook
     pnpmBuildHook
-    pnpm_11
+    pnpm_11_latest
     npmHooks.npmInstallHook
   ];
 
diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 07763edfe439..6a159bd45b60 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -7,7 +7,7 @@
   mpv-unwrapped,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   darwin,
   actool,
   copyDesktopItems,
@@ -19,7 +19,7 @@
 let
   electron = electron_43;
 
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildNpmPackage (finalAttrs: {
   pname = "feishin";
diff --git a/pkgs/by-name/fi/firecrawl-cli/package.nix b/pkgs/by-name/fi/firecrawl-cli/package.nix
index 83e952428283..718bc6d8198b 100644
--- a/pkgs/by-name/fi/firecrawl-cli/package.nix
+++ b/pkgs/by-name/fi/firecrawl-cli/package.nix
@@ -7,7 +7,7 @@
 
   makeWrapper,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
 
   nix-update-script,
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-keD3uhO0nBODJTN2L3luIhKUK4vTd2fxoEI8d8ihlog=";
   };
@@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/fi/firecrawl-mcp/package.nix b/pkgs/by-name/fi/firecrawl-mcp/package.nix
index 0e59b2968e19..36de859ccce5 100644
--- a/pkgs/by-name/fi/firecrawl-mcp/package.nix
+++ b/pkgs/by-name/fi/firecrawl-mcp/package.nix
@@ -7,7 +7,7 @@
 
   makeWrapper,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
 
   nix-update-script,
@@ -32,12 +32,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-LcLWmGRQN7Y0jzr1JECdOmNP3hLZG1i5/hRMvq+ae1M=";
   };
diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
index 18a3cabf0d1e..b43607a70c9d 100644
--- a/pkgs/by-name/fm/fmd-server/package.nix
+++ b/pkgs/by-name/fm/fmd-server/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   nix-update-script,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   stdenv,
   versionCheckHook,
@@ -27,7 +27,7 @@ buildGoModule (
 
     pnpmDeps = fetchPnpmDeps {
       inherit (ui) pname src;
-      pnpm = pnpm_11;
+      pnpm = pnpm_11_latest;
       sourceRoot = "${finalAttrs.src.name}/${ui.pnpmRoot}";
       fetcherVersion = 4;
       hash = "sha256-ACpYjIr+KLmspxdg4GZ4+mM8Yg8cyE972EZ64yy4CUA=";
@@ -55,7 +55,7 @@ buildGoModule (
       nativeBuildInputs = [
         nodejs
         pnpmConfigHook
-        pnpm_11
+        pnpm_11_latest
       ];
 
       buildPhase = ''
diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index b1ee8efd52db..115c915c5752 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -9,7 +9,7 @@
   nodejs,
   pnpmConfigHook,
   pnpmBuildHook,
-  pnpm_11,
+  pnpm_11_latest,
   makeShellWrapper,
   copyDesktopItems,
   darwin,
@@ -18,7 +18,7 @@
 }:
 let
   description = "Open Source YouTube app for privacy";
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
   electron = electron_44;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
index 88f668331eda..869ff581280c 100644
--- a/pkgs/by-name/fr/froide/package.nix
+++ b/pkgs/by-name/fr/froide/package.nix
@@ -8,14 +8,14 @@
   geos,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs,
   postgresql,
   postgresqlTestHook,
   playwright-driver,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   python = python3Packages.python.override {
     packageOverrides = self: super: {
diff --git a/pkgs/by-name/gh/ghost-cli/package.nix b/pkgs/by-name/gh/ghost-cli/package.nix
index 238f1965c6ef..f56fce0d2f63 100644
--- a/pkgs/by-name/gh/ghost-cli/package.nix
+++ b/pkgs/by-name/gh/ghost-cli/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   npmHooks,
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-u9g/EupJEkgq7vJMh+hkwNXj8d7oD9/5y83x4fJhLII=";
   };
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     npmHooks.npmInstallHook
   ];
 
diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index e6dc42e2437e..78fa81ae86ec 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -13,7 +13,7 @@
   openssh,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   stdenv,
   sqliteSupport ? true,
   nixosTests,
@@ -68,7 +68,7 @@ buildGo127Module (finalAttrs: {
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalFrontendAttrs) pname version src;
-      pnpm = pnpm_11;
+      pnpm = pnpm_11_latest;
       fetcherVersion = 4;
       hash = "sha256-ali72RBRH2tGUY7n2vQIxnIenxZZ7GdVtVcMAZZwa1w=";
     };
@@ -76,7 +76,7 @@ buildGo127Module (finalAttrs: {
     nativeBuildInputs = [
       nodejs
       pnpmConfigHook
-      pnpm_11
+      pnpm_11_latest
     ];
 
     __darwinAllowLocalNetworking = true;
diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
index 3f3e29af5f89..09749f290a0e 100644
--- a/pkgs/by-name/gi/gitify/package.nix
+++ b/pkgs/by-name/gi/gitify/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs_24,
@@ -15,7 +15,7 @@
   nix-update-script,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
   nodejs = nodejs_24;
   electron = electron_44;
 in
diff --git a/pkgs/by-name/he/helixnotes/package.nix b/pkgs/by-name/he/helixnotes/package.nix
index 1d178eceeee5..4b6de297e423 100644
--- a/pkgs/by-name/he/helixnotes/package.nix
+++ b/pkgs/by-name/he/helixnotes/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   cargo-tauri,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs,
   pkg-config,
   jq,
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-tBJIrILdromYkF19aQSChW0ZhBbK32GMQPleWVy1PuY=";
   };
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     cargo-tauri.hook
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     nodejs
     pkg-config
     jq
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index ea63e9393add..59319f2bc3d9 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   python3,
   nodejs,
   node-gyp,
@@ -39,7 +39,7 @@
   buildPackages,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   esbuild' = buildPackages.esbuild.override {
     buildGoModule =
diff --git a/pkgs/by-name/it/it-tools/package.nix b/pkgs/by-name/it/it-tools/package.nix
index c07a1b76ee6e..c67092b32e9e 100644
--- a/pkgs/by-name/it/it-tools/package.nix
+++ b/pkgs/by-name/it/it-tools/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
       version
       src
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-ju8YO0IHIGJtCi5TnxvfLUXcTqKWnTBKAGFBhzQJTok=";
   };
diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 3b89c9e6d5a0..f6daeb55cf99 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -12,7 +12,7 @@
   python3,
   srcOnly,
   removeReferencesTo,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   versionCheckHook,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     node-gyp
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   buildInputs = [
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-NdJtw0RoGVlXaxGnpPF09P2H+xhfH1antgmUJz0kzFE=";
   };
diff --git a/pkgs/by-name/ka/katex/package.nix b/pkgs/by-name/ka/katex/package.nix
index f0696d325880..6cb2be2dd721 100644
--- a/pkgs/by-name/ka/katex/package.nix
+++ b/pkgs/by-name/ka/katex/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmBuildHook,
   pnpmConfigHook,
   fetchPnpmDeps,
@@ -14,7 +14,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "katex";
diff --git a/pkgs/by-name/ku/kulala-fmt/package.nix b/pkgs/by-name/ku/kulala-fmt/package.nix
index 65ed85bbcc14..265fa599d010 100644
--- a/pkgs/by-name/ku/kulala-fmt/package.nix
+++ b/pkgs/by-name/ku/kulala-fmt/package.nix
@@ -6,7 +6,7 @@
   kulala-core,
   makeBinaryWrapper,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-wPMWFYRd3R570oAMORHTKamE0qcmIT+LFRuTiXFX97M=";
   };
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeBinaryWrapper
     nodejs
-    pnpm_11
+    pnpm_11_latest
     pnpmConfigHook
   ];
 
diff --git a/pkgs/by-name/le/lemmy-ui/package.nix b/pkgs/by-name/le/lemmy-ui/package.nix
index 722a69e9c198..c71b7c93bc6a 100644
--- a/pkgs/by-name/le/lemmy-ui/package.nix
+++ b/pkgs/by-name/le/lemmy-ui/package.nix
@@ -4,7 +4,7 @@
   libsass,
   vips,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   fetchFromGitHub,
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   buildInputs = [
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-slHRaBbao+Ocr5PeTXIfonkKDPfABrke9CHJubNdE3w=";
   };
diff --git a/pkgs/by-name/le/lessc/package.nix b/pkgs/by-name/le/lessc/package.nix
index 990fa1fa87eb..9d0e41363dc5 100644
--- a/pkgs/by-name/le/lessc/package.nix
+++ b/pkgs/by-name/le/lessc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   callPackage,
   testers,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-uV91YMyqWKXmGdx20Z0+rjJKF02vL7vdomY0IzAky9U=";
   };
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     nodejs
   ];
 
diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 4c5a3eab65f1..e837d6937d06 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   fetchPnpmDeps,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   nodejs,
   python3,
@@ -20,7 +20,7 @@
   nixosTests,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-authentication-service";
diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
index abe483f23802..011b99d0ec1d 100644
--- a/pkgs/by-name/ma/matrix-hookshot/package.nix
+++ b/pkgs/by-name/ma/matrix-hookshot/package.nix
@@ -7,7 +7,7 @@
   matrix-sdk-crypto-nodejs,
   pnpmConfigHook,
   cargo,
-  pnpm_11,
+  pnpm_11_latest,
   rustPlatform,
   rustc,
   aws-lc,
@@ -19,7 +19,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "matrix-hookshot";
diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
index 9031972991e9..850022845996 100644
--- a/pkgs/by-name/me/memos/package.nix
+++ b/pkgs/by-name/me/memos/package.nix
@@ -7,10 +7,10 @@
   lib,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildGo127Module (finalAttrs: {
   pname = "memos";
diff --git a/pkgs/by-name/mu/murmure/package.nix b/pkgs/by-name/mu/murmure/package.nix
index 054aba92b957..e989201d791b 100644
--- a/pkgs/by-name/mu/murmure/package.nix
+++ b/pkgs/by-name/mu/murmure/package.nix
@@ -13,7 +13,7 @@
   cargo-tauri,
   nodejs,
   pkg-config,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
 
   # buildInputs
@@ -38,7 +38,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   parakeet-model = fetchzip {
     url = "https://github.com/Kieirra/murmure-model/releases/download/1.0.0/parakeet-tdt-0.6b-v3-int8.zip";
diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 90aefea770fa..8ef4f10b2b7f 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -4,7 +4,7 @@
   nixosTests,
   fetchFromGitHub,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -38,14 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-yL95w+Jd5I5R6r/qNihvAJ4MX2LMyS9ICZzJnLxHR4s=";
   };
 
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     python3 # required to build sqlite3 bindings
     node-gyp # required to build sqlite3 bindings
     makeWrapper
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index bd761b7cdd78..c1c5906ca2a2 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -11,7 +11,7 @@
   fetchPnpmDeps,
   nodejs,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   versionCheckHook,
   netbird-management,
   netbird-proxy,
@@ -108,7 +108,7 @@ buildGoModule (finalAttrs: {
   ++ lib.optionals (componentName == "ui") [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     wails3
     # to convert the icons
     imagemagick
@@ -125,7 +125,7 @@ buildGoModule (finalAttrs: {
 
     sourceRoot = "${finalAttrs.src.name}/client/ui/frontend";
 
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-fcV0AeT1TZRtm/sTqZSYPE88Eh0tS/PHckN8Ef11RjM=";
   };
diff --git a/pkgs/by-name/ne/nezha-theme-user/package.nix b/pkgs/by-name/ne/nezha-theme-user/package.nix
index 6b0bf5d8f9d5..1e5e21cc8b47 100644
--- a/pkgs/by-name/ne/nezha-theme-user/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-user/package.nix
@@ -4,12 +4,12 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   nix-update-script,
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-user";
diff --git a/pkgs/by-name/ni/ni/package.nix b/pkgs/by-name/ni/ni/package.nix
index adc85adab3f6..e24a20009f61 100644
--- a/pkgs/by-name/ni/ni/package.nix
+++ b/pkgs/by-name/ni/ni/package.nix
@@ -5,13 +5,13 @@
   nodejs,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   npmHooks,
   versionCheckHook,
   nix-update-script,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ni";
diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
index 192bb8089b20..2bb58cd330a8 100644
--- a/pkgs/by-name/ob/obsidian-headless/package.nix
+++ b/pkgs/by-name/ob/obsidian-headless/package.nix
@@ -5,7 +5,7 @@
   nodejs,
   srcOnly,
   node-gyp,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeWrapper,
@@ -16,7 +16,7 @@
 
 let
   nodeSources = srcOnly nodejs;
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "obsidian-headless";
diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 874d79d79cb0..b8af0b502720 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs-slim_24,
   makeWrapper,
   versionCheckHook,
@@ -14,7 +14,7 @@
   version ? "2026.10.5",
 }:
 let
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
+  pnpm = pnpm_11_latest.override { nodejs-slim = nodejs-slim_24; };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openclaw";
diff --git a/pkgs/by-name/op/opencloud/generic.nix b/pkgs/by-name/op/opencloud/generic.nix
index 5d0bfa8bfec6..e19c2193c37a 100644
--- a/pkgs/by-name/op/opencloud/generic.nix
+++ b/pkgs/by-name/op/opencloud/generic.nix
@@ -26,7 +26,7 @@
   versionCheckHook,
   stdenvNoCC,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmBuildHook,
   pnpmConfigHook,
@@ -66,7 +66,7 @@ let
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
-      pnpm = pnpm_11;
+      pnpm = pnpm_11_latest;
       fetcherVersion = 4;
       hash = webPnpmDepsHash;
     };
@@ -74,7 +74,7 @@ let
     nativeBuildInputs = [
       nodejs
       pnpmConfigHook
-      pnpm_11
+      pnpm_11_latest
     ];
 
     buildPhase = ''
@@ -111,7 +111,7 @@ let
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
-      pnpm = pnpm_11;
+      pnpm = pnpm_11_latest;
       sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pnpmRoot}";
       fetcherVersion = 4;
       hash = idpWebPnpmDepsHash;
@@ -121,7 +121,7 @@ let
       nodejs
       pnpmConfigHook
       pnpmBuildHook
-      pnpm_11
+      pnpm_11_latest
     ];
 
     postBuild = ''
diff --git a/pkgs/by-name/op/openlist/frontend.nix b/pkgs/by-name/op/openlist/frontend.nix
index 37e5e62627ca..780679b29c0a 100644
--- a/pkgs/by-name/op/openlist/frontend.nix
+++ b/pkgs/by-name/op/openlist/frontend.nix
@@ -6,9 +6,9 @@
   fetchzip,
 
   nodejs,
-  openlistPnpm ? pnpm_11,
+  openlistPnpm ? pnpm_11_latest,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "openlist-frontend";
diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 6b788f5f5fdb..fc0b1b850965 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   pnpmBuildHook,
   nodejs_24,
@@ -21,7 +21,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 # Build with pnpm instead of buildRustPackage because the upstream npm CLI is the
 # JS-plugin-capable runtime. The standalone Rust `oxlint` binary intentionally
diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
index 7f213f840e34..6f07e27b2fbf 100644
--- a/pkgs/by-name/pa/papra/package.nix
+++ b/pkgs/by-name/pa/papra/package.nix
@@ -5,7 +5,7 @@
   node-gyp,
   fetchPnpmDeps,
   fetchFromGitHub,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   stdenv,
   lib,
@@ -17,7 +17,7 @@
   nixosTests,
 }:
 let
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
+  pnpm = pnpm_11_latest.override { nodejs-slim = nodejs-slim_26; };
   nodejs = nodejs_26;
   tsx' = tsx.override { nodejs-slim_24 = nodejs-slim_26; };
 in
diff --git a/pkgs/by-name/pg/pgrok/package.nix b/pkgs/by-name/pg/pgrok/package.nix
index 4a1473dca260..75b7baa7fa01 100644
--- a/pkgs/by-name/pg/pgrok/package.nix
+++ b/pkgs/by-name/pg/pgrok/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
 }:
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   postPatch = ''
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
       version
       src
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-8CLAtxqNgcVIUw4RKAy6jKlErmkgZYyVYFdrD+jyfAA=";
   };
diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 8e0ca13feeb1..67d9c34381c9 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
   stdenvNoCC,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
@@ -64,11 +64,11 @@ buildGoModule (finalAttrs: {
       nodejs
       pnpmConfigHook
       pnpmBuildHook
-      pnpm_11
+      pnpm_11_latest
     ];
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
-      pnpm = pnpm_11;
+      pnpm = pnpm_11_latest;
       fetcherVersion = 5;
       hash = "sha256-ioO8DfAs5UgqsRdwIHYhqQv67PLOslk03k+LXd1yKXA=";
     };
diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
index 0e04efa43357..c634f1baf2bc 100644
--- a/pkgs/by-name/po/porn-vault/package.nix
+++ b/pkgs/by-name/po/porn-vault/package.nix
@@ -2,7 +2,7 @@
   fetchFromGitLab,
   rustPlatform,
   lib,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   stdenv,
@@ -18,7 +18,7 @@
 let
   nodejs = nodejs_26;
   nodejs-slim = nodejs-slim_26;
-  pnpm' = pnpm_11.override { inherit nodejs-slim; };
+  pnpm' = pnpm_11_latest.override { inherit nodejs-slim; };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "porn-vault";
diff --git a/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix b/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix
index 315cb6ba3612..92c5ed56ef55 100644
--- a/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix
+++ b/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix
@@ -5,12 +5,12 @@
   nix-update-script,
   nodejs,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   stdenv,
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier-plugin-tailwindcss";
diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index d9e9a49a32d1..b75d37e3a5f1 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -6,14 +6,14 @@
   makeBinaryWrapper,
   nodejs,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   stdenv,
   versionCheckHook,
   yarn-berry,
   plugins ? [ ],
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   ## Blame NodeJS
   exportRelativePathOf =
diff --git a/pkgs/by-name/pr/prisma_7/package.nix b/pkgs/by-name/pr/prisma_7/package.nix
index 4b85e311234a..09705eda266d 100644
--- a/pkgs/by-name/pr/prisma_7/package.nix
+++ b/pkgs/by-name/pr/prisma_7/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   stdenv,
   nodejs_26,
-  pnpm_11,
+  pnpm_11_latest,
   prisma-engines_7,
   jq,
   makeWrapper,
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     jq
     makeWrapper
     moreutils
-    pnpm_11
+    pnpm_11_latest
   ];
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-N7dbJ064+vFRjvCmpz5Fr5Xk3egVXxQo1LDILwgBeGo=";
   };
diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index c8ff9206ab9f..2f7fbf2d8bc5 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -6,7 +6,7 @@
   buildGoModule,
   nodejs,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   fetchFromGitHub,
   nixosTests,
@@ -63,7 +63,7 @@ let
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAssetsAttrs) pname version src;
-      pnpm = pnpm_11;
+      pnpm = pnpm_11_latest;
       fetcherVersion = 4;
       hash = "sha256-39gQDCdBq4QtEEBpZvF4h9AyQduS4lq0tgKLYe+pNUc=";
     };
@@ -71,7 +71,7 @@ let
     nativeBuildInputs = [
       nodejs
       pnpmConfigHook
-      pnpm_11
+      pnpm_11_latest
     ];
 
     env.CI = true;
diff --git a/pkgs/by-name/py/pyright/package.nix b/pkgs/by-name/py/pyright/package.nix
index 4940045637bc..c831d4ac8c63 100644
--- a/pkgs/by-name/py/pyright/package.nix
+++ b/pkgs/by-name/py/pyright/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   nodejs,
   makeBinaryWrapper,
@@ -38,14 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-juei/EB2z5h2t1l2aocxuWY8WLfh/gxNKDI5ZB3h9PM=";
   };
 
   nativeBuildInputs = [
     nodejs
-    pnpm_11
+    pnpm_11_latest
     pnpmConfigHook
     makeBinaryWrapper
   ];
diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
index d97ee13e813d..a46fc0fe73de 100644
--- a/pkgs/by-name/qw/qwen-code/package.nix
+++ b/pkgs/by-name/qw/qwen-code/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   buildNpmPackage,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   fetchFromGitHub,
@@ -66,7 +66,7 @@ let
       };
     } hookScript;
 
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildNpmPackage (finalAttrs: {
   pname = "qwen-code";
diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index 9fb6efbbb73b..15d60701949e 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -10,11 +10,11 @@
   makeWrapper,
   nix-update-script,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index 717397a74e0a..4417d3f71aaa 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   cargo-tauri,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
@@ -24,7 +24,7 @@
   nix-update-script,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rayburst";
diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 190c1ea4fdad..69d8a7616962 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -18,7 +18,7 @@
   nodejs,
   openssl,
   pkg-config,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   rustPlatform,
   wrapGAppsHook3,
@@ -60,7 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pnpmRoot = "../..";
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname src version;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 5;
     hash = "sha256-IKEhkEWNI1jclessSFKxUNmDnGtiLRhntVX9tEzeC2Y=";
   };
@@ -114,7 +114,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargo-tauri.hook
     nodejs
     pkg-config
-    pnpm_11
+    pnpm_11_latest
     pnpmConfigHook
     rustPlatform.bindgenHook
     wrapGAppsHook3
diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index a3797f88f0ca..17c0ab09017b 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   nodejs_26,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -18,7 +18,7 @@
 
 let
   nodejs = nodejs_26;
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
diff --git a/pkgs/by-name/rm/rmfakecloud/package.nix b/pkgs/by-name/rm/rmfakecloud/package.nix
index 054ab143f7e7..6a8be58efa7c 100644
--- a/pkgs/by-name/rm/rmfakecloud/package.nix
+++ b/pkgs/by-name/rm/rmfakecloud/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   enableWebui ? true,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
@@ -33,7 +33,7 @@ buildGoModule rec {
       ;
     sourceRoot = "${src.name}/ui";
     pnpmLock = "${src}/ui/pnpm-lock.yaml";
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-UQT6uYusDw7Hd+1URrSQkyorajih6oF0LSMpPZy9K1w=";
   };
@@ -49,7 +49,7 @@ buildGoModule rec {
   nativeBuildInputs = lib.optionals enableWebui [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   # ... or don't embed it in the server
diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 14fce238ffbc..a12fec223aba 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   nodejs,
   rustPlatform,
@@ -17,7 +17,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 4231924dec5b..4f9e6877ce23 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -4,7 +4,7 @@
   lib,
   nodejs_24,
   pnpm_10,
-  pnpm_11,
+  pnpm_11_latest,
   node-gyp,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -33,7 +33,7 @@ assert lib.throwIf (commandLineArgs != "")
   true;
 let
   nodejs = nodejs_24;
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
   electron = electron_45;
 
   libsignal-node = callPackage ./libsignal-node.nix { };
diff --git a/pkgs/by-name/si/sing-box-dashboard/package.nix b/pkgs/by-name/si/sing-box-dashboard/package.nix
index 6bf2ba536aac..605bc608f061 100644
--- a/pkgs/by-name/si/sing-box-dashboard/package.nix
+++ b/pkgs/by-name/si/sing-box-dashboard/package.nix
@@ -5,11 +5,11 @@
   fetchPnpmDeps,
 
   # nativeBuildInputs
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildNpmPackage (finalAttrs: {
   pname = "sing-box-dashboard";
diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 908d878dd956..dcc29c5c082b 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -6,7 +6,7 @@
   replaceVars,
   pandoc,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
@@ -23,7 +23,7 @@
 let
   inherit (stdenv.hostPlatform) isLinux isDarwin system;
 
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   platformIds = {
     "x86_64-linux" = "linux";
diff --git a/pkgs/by-name/sk/sketchybar-app-font/package.nix b/pkgs/by-name/sk/sketchybar-app-font/package.nix
index fc35724c4b75..266f4bd9bd8e 100644
--- a/pkgs/by-name/sk/sketchybar-app-font/package.nix
+++ b/pkgs/by-name/sk/sketchybar-app-font/package.nix
@@ -1,7 +1,7 @@
 {
   fetchFromGitHub,
   lib,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   stdenvNoCC,
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-zFheFcVSCZWDrThn5PnxhJscRhLG/psSI8Q8g48nXNU=";
   };
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/so/sone/package.nix b/pkgs/by-name/so/sone/package.nix
index 4e93de5e3164..f6b75e4968d9 100644
--- a/pkgs/by-name/so/sone/package.nix
+++ b/pkgs/by-name/so/sone/package.nix
@@ -17,12 +17,12 @@
   nodejs,
   openssl,
   pkg-config,
-  pnpm_11,
+  pnpm_11_latest,
   webkitgtk_4_1,
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sone";
diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index b6090f8763c7..15c47e58e847 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeWrapper,
@@ -22,7 +22,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   sparkle-service = buildGoModule {
     pname = "sparkle-service";
diff --git a/pkgs/by-name/sq/sql-formatter/package.nix b/pkgs/by-name/sq/sql-formatter/package.nix
index 8d35b63971e3..3526934e8b02 100644
--- a/pkgs/by-name/sq/sql-formatter/package.nix
+++ b/pkgs/by-name/sq/sql-formatter/package.nix
@@ -4,13 +4,13 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs,
   makeBinaryWrapper,
   nix-update-script,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sql-formatter";
diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index ebde3949979f..0bcebe4dc088 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -9,7 +9,7 @@
   makeWrapper,
   removeReferencesTo,
   copyDesktopItems,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs,
   electron_43,
   resvg,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     removeReferencesTo
     makeWrapper
     nodejs
-    pnpm_11
+    pnpm_11_latest
     zip
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       ;
     fetcherVersion = 4;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     hash = "sha256-DvSlM26E2Bbv7cwchxeh3QbAaSx2D+8V0hAh7Eb2/Aw=";
   };
 
diff --git a/pkgs/by-name/st/stylelint-lsp/package.nix b/pkgs/by-name/st/stylelint-lsp/package.nix
index 0749b80460e4..a61e44c9bd39 100644
--- a/pkgs/by-name/st/stylelint-lsp/package.nix
+++ b/pkgs/by-name/st/stylelint-lsp/package.nix
@@ -2,7 +2,7 @@
   fetchFromGitHub,
   lib,
   nodejs-slim,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
@@ -12,7 +12,7 @@
   stylelint-lsp,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stylelint-lsp";
diff --git a/pkgs/by-name/su/sub-store-frontend/package.nix b/pkgs/by-name/su/sub-store-frontend/package.nix
index 2f0bb010550c..022b103272aa 100644
--- a/pkgs/by-name/su/sub-store-frontend/package.nix
+++ b/pkgs/by-name/su/sub-store-frontend/package.nix
@@ -3,14 +3,14 @@
   buildNpmPackage,
   fetchFromGitHub,
 
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   nix-update-script,
   nodejs,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store-frontend";
diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index 9668fe58f185..997b06946af8 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -3,7 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
 
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeBinaryWrapper,
@@ -12,7 +12,7 @@
   nodejs,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
diff --git a/pkgs/by-name/sv/svgo/package.nix b/pkgs/by-name/sv/svgo/package.nix
index ae001b144066..939ea197cce6 100644
--- a/pkgs/by-name/sv/svgo/package.nix
+++ b/pkgs/by-name/sv/svgo/package.nix
@@ -4,14 +4,14 @@
   makeWrapper,
   nodejs,
   stdenv,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmBuildHook,
   pnpmConfigHook,
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svgo";
diff --git a/pkgs/by-name/sy/synchrony/package.nix b/pkgs/by-name/sy/synchrony/package.nix
index ff92f3cda5f7..1adb54198edc 100644
--- a/pkgs/by-name/sy/synchrony/package.nix
+++ b/pkgs/by-name/sy/synchrony/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   nix-update-script,
@@ -24,12 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 5;
     hash = "sha256-Z0TGkxxmLh6ddmydsagc/bGA3oqlccvMNAq3msKCd8c=";
   };
diff --git a/pkgs/by-name/ta/tabby-agent/package.nix b/pkgs/by-name/ta/tabby-agent/package.nix
index f53f6d877d11..f43af2e1972c 100644
--- a/pkgs/by-name/ta/tabby-agent/package.nix
+++ b/pkgs/by-name/ta/tabby-agent/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   wrapGAppsHook3,
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     wrapGAppsHook3
   ];
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-idEByCnQmqpnvni0RahZ7qEa0C/0zVPRFv0jaj3BcnM=";
   };
diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 63494663bd29..7242634006c5 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -9,7 +9,7 @@
   srcOnly,
   removeReferencesTo,
   nodejs-slim_24,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -19,7 +19,7 @@
 }:
 let
   nodeSources = srcOnly nodejs-slim_24;
-  pnpm' = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
+  pnpm' = pnpm_11_latest.override { nodejs-slim = nodejs-slim_24; };
   esbuild' = esbuild.override {
     buildGoModule =
       args:
diff --git a/pkgs/by-name/ta/taze/package.nix b/pkgs/by-name/ta/taze/package.nix
index 0c5c83c72fb4..05ff35a5b0f2 100644
--- a/pkgs/by-name/ta/taze/package.nix
+++ b/pkgs/by-name/ta/taze/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   npmHooks,
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-aML7uHmW3JWYkCaZnQV1OnVWiueQZ3ilT9KH6l6vGJA=";
   };
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     npmHooks.npmInstallHook
   ];
 
diff --git a/pkgs/by-name/ti/tinyauth/package.nix b/pkgs/by-name/ti/tinyauth/package.nix
index c3aaa9a0a5f9..eeba811ee641 100644
--- a/pkgs/by-name/ti/tinyauth/package.nix
+++ b/pkgs/by-name/ti/tinyauth/package.nix
@@ -6,7 +6,7 @@
   nodejs-slim,
   pnpmConfigHook,
   pnpmBuildHook,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   nixosTests,
   nix-update-script,
@@ -47,13 +47,13 @@ buildGoModule (finalAttrs: {
       nodejs-slim
       pnpmConfigHook
       pnpmBuildHook
-      pnpm_11
+      pnpm_11_latest
     ];
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       sourceRoot = "${finalAttrs.src.name}/frontend";
-      pnpm = pnpm_11;
+      pnpm = pnpm_11_latest;
       fetcherVersion = 4;
       hash = "sha256-gRn1hLzNcC7lcWOj6IllBNzhkUS7IzOPzGFc568cb8w=";
     };
diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index 6c93752ba725..800478ba02b9 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -14,7 +14,7 @@
   nodejs,
   sqlite,
   zstd,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   versionCheckHook,
   nix-update-script,
@@ -22,7 +22,7 @@
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
diff --git a/pkgs/by-name/tr/tranquil-pds-frontend/package.nix b/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
index cb8160ae6044..ea3c4f545ff9 100644
--- a/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
+++ b/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
@@ -3,12 +3,12 @@
   stdenvNoCC,
   fetchFromTangled,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   fetchPnpmDeps,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tranquil-frontend";
diff --git a/pkgs/by-name/tt/ttnn-visualizer/package.nix b/pkgs/by-name/tt/ttnn-visualizer/package.nix
index 8acfd3a6e91e..54c84a4abc70 100644
--- a/pkgs/by-name/tt/ttnn-visualizer/package.nix
+++ b/pkgs/by-name/tt/ttnn-visualizer/package.nix
@@ -4,7 +4,7 @@
   fetchPnpmDeps,
   nodejs_24,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   python3,
   stdenvNoCC,
   writeShellScriptBin,
@@ -35,7 +35,7 @@ let
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) src pname version;
-      pnpm = pnpm_11;
+      pnpm = pnpm_11_latest;
       fetcherVersion = 4;
       hash = "sha256-lVFVvi/ORiCbYOzuAczUkLyrsUFyo6cfpv6tjaAWBMc=";
       postPatch = patchNodeEngine;
@@ -43,7 +43,7 @@ let
 
     nativeBuildInputs = [
       nodejs_24
-      pnpm_11
+      pnpm_11_latest
       pnpmConfigHook
     ];
 
diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
index d44abb2a2a5c..22f8315c024e 100644
--- a/pkgs/by-name/up/upbrr/package.nix
+++ b/pkgs/by-name/up/upbrr/package.nix
@@ -6,7 +6,7 @@
   stdenvNoCC,
   nix-update-script,
   nodejs-slim_24,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
@@ -14,7 +14,7 @@
   makeBinaryWrapper,
 }:
 let
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
+  pnpm = pnpm_11_latest.override { nodejs-slim = nodejs-slim_24; };
 in
 buildGo127Module (finalAttrs: {
   pname = "upbrr";
diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
index 6c95c6397564..c02760859200 100644
--- a/pkgs/by-name/vt/vtsls/package.nix
+++ b/pkgs/by-name/vt/vtsls/package.nix
@@ -5,7 +5,7 @@
   nodejs-slim_26,
   gitMinimal,
   gitSetupHook,
-  pnpm_11,
+  pnpm_11_latest,
   fetchPnpmDeps,
   pnpmConfigHook,
   nix-update-script,
@@ -13,7 +13,7 @@
   runCommand,
 }:
 let
-  pnpm' = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
+  pnpm' = pnpm_11_latest.override { nodejs-slim = nodejs-slim_26; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vtsls";
diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index cc1ec17a3f1c..89bb33a19f16 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs-slim,
   nix-update-script,
   makeBinaryWrapper,
@@ -12,7 +12,7 @@
   vue-language-server,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vue-language-server";
diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
index 846808833c0a..172c76912d46 100644
--- a/pkgs/by-name/wa/waypaper-engine/package.nix
+++ b/pkgs/by-name/wa/waypaper-engine/package.nix
@@ -2,7 +2,7 @@
   fetchPnpmDeps,
   lib,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   stdenv,
   fetchFromGitHub,
@@ -14,7 +14,7 @@
   feh,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 
   version = "3.3.0";
 
diff --git a/pkgs/by-name/wo/wox/plugin-host-nodejs.nix b/pkgs/by-name/wo/wox/plugin-host-nodejs.nix
index d933ab9004c6..c15c3f17d78b 100644
--- a/pkgs/by-name/wo/wox/plugin-host-nodejs.nix
+++ b/pkgs/by-name/wo/wox/plugin-host-nodejs.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   nodejs,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   typescript,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       sourceRoot
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-6zQDbNUxysqwrRaEMp8Sb5Vcf2HdkkdrdCpJwG8pHSs=";
   };
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     typescript
   ];
 
diff --git a/pkgs/by-name/yo/your_spotify/client.nix b/pkgs/by-name/yo/your_spotify/client.nix
index c429ae8c7256..24f9e16e1d0f 100644
--- a/pkgs/by-name/yo/your_spotify/client.nix
+++ b/pkgs/by-name/yo/your_spotify/client.nix
@@ -6,7 +6,7 @@
   pnpmDeps,
   apiEndpoint ? "http://localhost:3000",
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs,
 }:
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     nodejs
   ];
 
diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
index 764efd7f0387..a2ce7a95e6ac 100644
--- a/pkgs/by-name/yo/your_spotify/package.nix
+++ b/pkgs/by-name/yo/your_spotify/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs,
   makeWrapper,
   callPackage,
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-eUAzQ+LV+RZs/QEb5r7l9cisBjjWU8eGMm2r9ZNXmX8=";
   };
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
     nodejs
   ];
 
diff --git a/pkgs/development/python-modules/django-filingcabinet/default.nix b/pkgs/development/python-modules/django-filingcabinet/default.nix
index 76492457443c..e8f02f1363cd 100644
--- a/pkgs/development/python-modules/django-filingcabinet/default.nix
+++ b/pkgs/development/python-modules/django-filingcabinet/default.nix
@@ -31,13 +31,13 @@
   playwright-driver,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_11_latest,
   nodejs,
   markdown,
   nh3,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildPythonPackage (finalAttrs: {
   pname = "django-filingcabinet";
diff --git a/pkgs/development/python-modules/optuna-dashboard/default.nix b/pkgs/development/python-modules/optuna-dashboard/default.nix
index 850bbcb43d47..7d8f3c9ab05c 100644
--- a/pkgs/development/python-modules/optuna-dashboard/default.nix
+++ b/pkgs/development/python-modules/optuna-dashboard/default.nix
@@ -25,11 +25,11 @@
   tqdm,
   fetchPnpmDeps,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 buildPythonPackage (finalAttrs: {
   pname = "optuna-dashboard";
diff --git a/pkgs/development/tools/language-servers/ansible-language-server/default.nix b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
index ff3bc5d6efb4..7e6e1b90d015 100644
--- a/pkgs/development/tools/language-servers/ansible-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   makeWrapper,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   python3,
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_11_latest
   ];
 
   pnpmWorkspaces = [ "@ansible/ansible-language-server" ];
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
       version
       src
       ;
-    pnpm = pnpm_11;
+    pnpm = pnpm_11_latest;
     fetcherVersion = 4;
     hash = "sha256-BJkPE4dNDNIUL6+LeFXTTCWNf5njItHuM/rHMkmxLJk=";
   };
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.nix
index 13d8fc21e5e8..7e83e21c8c13 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.nix
@@ -4,13 +4,13 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   nix-update-script,
 }:
 
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-forecast-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-forecast-card/package.nix
index d2227df94573..b6ff64eb6cc2 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-forecast-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-forecast-card/package.nix
@@ -3,12 +3,12 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   nodejs,
-  pnpm_11,
+  pnpm_11_latest,
   pnpmConfigHook,
   stdenvNoCC,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_11_latest;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "weather-forecast-card";

From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Tue, 15 Dec 2026 09:58:43 +0000
Message-ID: <602710.patch.6413ac942f10@nixpkgs.nixlore.dev>
In-Reply-To: <602710@nixpkgs.nixlore.dev>
References: <602710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602710/commits/6413ac942f10ebeb07cf70521d20913f7b3ca575
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated using https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect
continuation of: #584737
---
 pkgs/by-name/ab/above/package.nix                         | 6 +++---
 pkgs/by-name/ar/arwen/package.nix                         | 4 ++--
 pkgs/by-name/be/betaflight-configurator/package.nix       | 4 ++--
 pkgs/by-name/br/brogue-ce/package.nix                     | 4 ++--
 pkgs/by-name/bu/bumpp/package.nix                         | 6 +++---
 pkgs/by-name/ch/chuckya/package.nix                       | 4 ++--
 pkgs/by-name/cl/clash-rs/package.nix                      | 4 ++--
 .../package.nix                                           | 4 ++--
 pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix     | 6 +++---
 pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix     | 4 ++--
 pkgs/by-name/co/cosmic-ext-applet-weather/package.nix     | 4 ++--
 pkgs/by-name/co/cosmic-ext-calculator/package.nix         | 6 +++---
 pkgs/by-name/co/cosmic-ext-ctl/package.nix                | 6 +++---
 pkgs/by-name/co/cosmic-ext-tweaks/package.nix             | 6 +++---
 pkgs/by-name/co/coze/package.nix                          | 4 ++--
 pkgs/by-name/de/deja/package.nix                          | 4 ++--
 pkgs/by-name/de/dezoomify-rs/package.nix                  | 6 +++---
 pkgs/by-name/en/enroll/package.nix                        | 6 +++---
 pkgs/by-name/ex/examine/package.nix                       | 8 ++++----
 pkgs/by-name/fc/fcitx5-vinput/package.nix                 | 6 +++---
 pkgs/by-name/fi/firefox-devtools-mcp/package.nix          | 6 +++---
 pkgs/by-name/fo/forecast/package.nix                      | 6 +++---
 pkgs/by-name/gm/gmap/package.nix                          | 6 +++---
 pkgs/by-name/gv/gvisor/package.nix                        | 6 +++---
 pkgs/by-name/hi/hindsight-api-slim/package.nix            | 4 ++--
 pkgs/by-name/hi/hindsight-cli/package.nix                 | 4 ++--
 pkgs/by-name/ho/homer/package.nix                         | 6 +++---
 pkgs/by-name/ku/kubectl-ai/package.nix                    | 4 ++--
 pkgs/by-name/ld/ldap-manager/package.nix                  | 6 +++---
 pkgs/by-name/li/libation/package.nix                      | 6 +++---
 pkgs/by-name/ma/mailcraft/package.nix                     | 6 +++---
 pkgs/by-name/mc/mcontrolcenter/package.nix                | 4 ++--
 pkgs/by-name/me/mev-boost/package.nix                     | 4 ++--
 pkgs/by-name/ni/ni/package.nix                            | 6 +++---
 pkgs/by-name/no/novalist/package.nix                      | 6 +++---
 pkgs/by-name/nt/ntpd-rs/package.nix                       | 8 ++++----
 pkgs/by-name/op/openshell/package.nix                     | 4 ++--
 pkgs/by-name/py/pyrefly/package.nix                       | 4 ++--
 pkgs/by-name/qd/qdl/package.nix                           | 4 ++--
 pkgs/by-name/qu/quick-webapps/package.nix                 | 4 ++--
 pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix     | 4 ++--
 pkgs/by-name/ra/rayforge/package.nix                      | 6 +++---
 pkgs/by-name/so/sourcegit/package.nix                     | 6 +++---
 pkgs/by-name/su/sunshine/package.nix                      | 4 ++--
 pkgs/by-name/ta/tasks/package.nix                         | 6 +++---
 pkgs/by-name/ta/taze/package.nix                          | 6 +++---
 pkgs/by-name/to/todoist-cli/package.nix                   | 4 ++--
 pkgs/by-name/wa/watson/package.nix                        | 8 ++++----
 pkgs/by-name/ye/yek/package.nix                           | 6 +++---
 .../development/python-modules/actron-neo-api/default.nix | 6 +++---
 .../python-modules/biocommons-seqrepo/default.nix         | 4 ++--
 .../python-modules/django-embed-video/default.nix         | 6 +++---
 pkgs/development/python-modules/django-ical/default.nix   | 6 +++---
 .../python-modules/django-model-utils/default.nix         | 6 +++---
 .../python-modules/django-recurrence/default.nix          | 6 +++---
 pkgs/development/python-modules/django-taggit/default.nix | 6 +++---
 .../development/python-modules/html-sanitizer/default.nix | 6 +++---
 pkgs/development/python-modules/iometer/default.nix       | 6 +++---
 pkgs/development/python-modules/ome-zarr/default.nix      | 4 ++--
 pkgs/development/python-modules/pyduotecno/default.nix    | 6 +++---
 pkgs/development/python-modules/raygeo/default.nix        | 6 +++---
 pkgs/development/python-modules/th1/default.nix           | 4 ++--
 .../python-modules/todoist-api-python/default.nix         | 6 +++---
 pkgs/development/python-modules/toktok-rs/default.nix     | 6 +++---
 pkgs/development/python-modules/unicodedata2/default.nix  | 4 ++--
 pkgs/development/python-modules/wtforms/3_3.nix           | 6 +++---
 .../tcl-modules/by-name/tc/tcl-fcgi/package.nix           | 4 ++--
 67 files changed, 177 insertions(+), 177 deletions(-)

diff --git a/pkgs/by-name/ab/above/package.nix b/pkgs/by-name/ab/above/package.nix
index 1a5d95995d58..8fa3d58fc9c9 100644
--- a/pkgs/by-name/ab/above/package.nix
+++ b/pkgs/by-name/ab/above/package.nix
@@ -10,7 +10,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "caster0x00";
+    owner = "ifritnoises";
     repo = "Above";
     tag = "v${finalAttrs.version}";
     hash = "sha256-wyXWGfthzJeHZoJe4OKe9k2BIwLae/aOUtiJpT4SfHw=";
@@ -28,8 +28,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Invisible network protocol sniffer";
-    homepage = "https://github.com/caster0x00/Above";
-    changelog = "https://github.com/caster0x00/Above/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/ifritnoises/above";
+    changelog = "https://github.com/ifritnoises/above/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "above";
diff --git a/pkgs/by-name/ar/arwen/package.nix b/pkgs/by-name/ar/arwen/package.nix
index 71d35e8a80e3..795d7f984053 100644
--- a/pkgs/by-name/ar/arwen/package.nix
+++ b/pkgs/by-name/ar/arwen/package.nix
@@ -9,7 +9,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.0.5-unstable-2026-04-07";
 
   src = fetchFromGitHub {
-    owner = "nichmor";
+    owner = "nichtmacho";
     repo = "arwen";
     rev = "696351a8c208315b0dfd4a1e5c37288a689ccd2e";
     hash = "sha256-6RW8BeKjoxeO8SBz/VdZGnrRW+EIKq5NtrFdM0lx0+o=";
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       widely-used patchelf (for ELF files) and install_name_tool (for Mach-O
       files). It combines the core functionalities of both into a single tool.
     '';
-    homepage = "https://github.com/nichmor/arwen";
+    homepage = "https://github.com/nichtmacho/arwen";
     mainProgram = "arwen";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
index f9dfbe2ed882..5def3991b5b2 100644
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ b/pkgs/by-name/be/betaflight-configurator/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "2026.6.2";
   src = fetchFromGitHub {
     owner = "betaflight";
-    repo = "betaflight-configurator";
+    repo = "betaflight-app";
     tag = "${finalAttrs.version}";
     hash = "sha256-vh95IiGBaMLtmn87f/fsvP5qM+DgU7CP1+19t3oi5rs=";
   };
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       Various types of aircraft are supported by the tool and by Betaflight, e.g. quadcopters, hexacopters, octocopters and fixed-wing aircraft.
     '';
-    homepage = "https://github.com/betaflight/betaflight-configurator";
+    homepage = "https://github.com/betaflight/betaflight-app";
     changelog = "https://betaflight.com/docs/category/release-notes";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/br/brogue-ce/package.nix b/pkgs/by-name/br/brogue-ce/package.nix
index 6cfd5f0162d9..21e1d628078d 100644
--- a/pkgs/by-name/br/brogue-ce/package.nix
+++ b/pkgs/by-name/br/brogue-ce/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.16";
 
   src = fetchFromGitHub {
-    owner = "tmewett";
+    owner = "BrogueCE";
     repo = "BrogueCE";
     rev = "v${finalAttrs.version}";
     hash = "sha256-5Z2Z5Er0BcKb+MhRDbVTBOie5JpX6iT5uj2bFwBMeKY=";
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Community-lead fork of the minimalist roguelike game Brogue";
     mainProgram = "brogue-ce";
-    homepage = "https://github.com/tmewett/BrogueCE";
+    homepage = "https://github.com/BrogueCE/BrogueCE";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       fgaz
diff --git a/pkgs/by-name/bu/bumpp/package.nix b/pkgs/by-name/bu/bumpp/package.nix
index 95c2adc385eb..3d464ea78fde 100644
--- a/pkgs/by-name/bu/bumpp/package.nix
+++ b/pkgs/by-name/bu/bumpp/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "12.2.0";
 
   src = fetchFromGitHub {
-    owner = "antfu-collective";
+    owner = "made-in-common";
     repo = "bumpp";
     tag = "v${finalAttrs.version}";
     hash = "sha256-AMi4qMYU1BRfLaoGHAv3VcBxeYc+TNhvWBLH+npwiUU=";
@@ -58,8 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Interactive CLI that bumps your version numbers and more";
-    homepage = "https://github.com/antfu-collective/bumpp";
-    changelog = "https://github.com/antfu-collective/bumpp/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/made-in-common/bumpp";
+    changelog = "https://github.com/made-in-common/bumpp/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
     mainProgram = "bumpp";
diff --git a/pkgs/by-name/ch/chuckya/package.nix b/pkgs/by-name/ch/chuckya/package.nix
index cf197bc38c39..e00a52c2222c 100644
--- a/pkgs/by-name/ch/chuckya/package.nix
+++ b/pkgs/by-name/ch/chuckya/package.nix
@@ -13,7 +13,7 @@
 let
   src = fetchFromGitHub {
     owner = "TheEssem";
-    repo = "mastodon";
+    repo = "chuckya";
     rev = "2ec059d357179b74fc33c563a35d0167f1740f7f";
     hash = "sha256-mBhUDl1uc8ZEYvNXJ4yiGSMgYrbe/PC1lIMTtkg9MUc=";
   };
@@ -37,7 +37,7 @@ in
 
     meta = {
       description = "Close-to-upstream soft fork of Mastodon Glitch Edition";
-      homepage = "https://github.com/TheEssem/mastodon";
+      homepage = "https://github.com/TheEssem/chuckya";
       license = lib.licenses.agpl3Plus;
       maintainers = with lib.maintainers; [ defelo ];
     };
diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index 85af076f57c0..08e1caa6ed42 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.12.0";
 
   src = fetchFromGitHub {
-    owner = "Watfaq-legacy";
+    owner = "Watfaq";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
     hash = "sha256-FH0Y8KzAEYX4pJs19ycxGfMS6pY/Ln0NbsxAvBxBCz0=";
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Custom protocol, rule based network proxy software";
-    homepage = "https://github.com/Watfaq-legacy/clash-rs";
+    homepage = "https://github.com/Watfaq/clash-rs";
     mainProgram = "clash";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aaronjheng ];
diff --git a/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix b/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
index de922a239d9a..30215cb6bc9e 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage {
   version = "0.0.1-unstable-2026-02-15";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ext-applet-external-monitor-brightness";
     rev = "f84c46dfa89c369484cc616d15485ae1bf257803";
     hash = "sha256-uEoLhVIv25KNoDD28HIIMutxR2nv+AIapSRlz+ETGuQ=";
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     description = "Applet to control the brightness of external monitors";
-    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-external-monitor-brightness";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-applet-external-monitor-brightness";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-applet-external-monitor-brightness";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix b/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
index 7d6c0412758a..c4ce3793fab1 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.2.0";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ext-applet-minimon";
     tag = "v${finalAttrs.version}";
     hash = "sha256-0ZLyjcn+h/IUXEMbTvbyKI7Qt5YRNBxUXV/7OHRsHLU=";
@@ -42,9 +42,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/cosmic-ext-applet-minimon/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-ext-orbit/cosmic-ext-applet-minimon/releases/tag/v${finalAttrs.version}";
     description = "COSMIC applet for displaying CPU/Memory/Network/Disk/GPU usage in the Panel or Dock";
-    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-minimon";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-applet-minimon";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-applet-minimon";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
index 0fc54dd08d64..2b85522e03e1 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage {
   version = "0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ext-applet-sysinfo";
     rev = "0182fec1d57e8a45cd2a99339ba0f103ee51bad0";
     hash = "sha256-eKhvo/qsmkxM9NCVn7aMSv3uojY+RuCnU0UuhBFArRU=";
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     description = "Simple system info applet for COSMIC";
-    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-sysinfo";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-applet-sysinfo";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-applet-sysinfo";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
index 2e517351cdce..ae837a8cc52e 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage {
   version = "0-unstable-2026-12-16";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ext-applet-weather";
     rev = "32e41cbcf86b9df2a81365eddbfe2c828afccabe";
     hash = "sha256-KBtYdNBj5n8OzMfrgjL0sgiV0ckV7I2Y0h2rrlWjMyY=";
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     description = "Simple weather info applet for COSMIC";
-    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-weather";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-applet-weather";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-applet-weather";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/co/cosmic-ext-calculator/package.nix b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
index 1f542e903a8f..0ef53b785919 100644
--- a/pkgs/by-name/co/cosmic-ext-calculator/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.2.1";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ext-calculator";
     tag = finalAttrs.version;
     hash = "sha256-t8xuM0B2eh2AbAhDgSOGapTwmmm9eC+wHsqwq4Jn5yU=";
@@ -52,9 +52,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/cosmic-ext-calculator/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-ext-orbit/cosmic-ext-calculator/releases/tag/${finalAttrs.version}";
     description = "Calculator for the COSMIC Desktop Environment";
-    homepage = "https://github.com/cosmic-utils/cosmic-ext-calculator";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-calculator";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-calculator";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/co/cosmic-ext-ctl/package.nix b/pkgs/by-name/co/cosmic-ext-ctl/package.nix
index dd454f71c43c..a99929e61847 100644
--- a/pkgs/by-name/co/cosmic-ext-ctl/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-ctl/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.6.0";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ctl";
     tag = "v${finalAttrs.version}";
     hash = "sha256-v3lNcXvSbTtCCosPD0z5ubksrBF9b0ATWfmLfF6MzvI=";
@@ -27,8 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "CLI for COSMIC Desktop configuration management";
-    changelog = "https://github.com/cosmic-utils/cosmic-ctl/releases/tag/v${finalAttrs.version}";
-    homepage = "https://github.com/cosmic-utils/cosmic-ctl";
+    changelog = "https://github.com/cosmic-ext-orbit/cosmic-ctl/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ctl";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
     mainProgram = "cosmic-ctl";
diff --git a/pkgs/by-name/co/cosmic-ext-tweaks/package.nix b/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
index 9252a6b60566..ec7ad8aa1ae0 100644
--- a/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.2.2";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ext-tweaks";
     tag = finalAttrs.version;
     hash = "sha256-kREYDT42Xh/APrZAs3uho6Mw2MNEGeG0jc00I2yQemI=";
@@ -52,9 +52,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/cosmic-ext-tweaks/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-ext-orbit/cosmic-ext-tweaks/releases/tag/${finalAttrs.version}";
     description = "Tweaking tool for the COSMIC Desktop Environment";
-    homepage = "https://github.com/cosmic-utils/cosmic-ext-tweaks";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-tweaks";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-tweaks";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/co/coze/package.nix b/pkgs/by-name/co/coze/package.nix
index a2019e841897..c2442c16c5d8 100644
--- a/pkgs/by-name/co/coze/package.nix
+++ b/pkgs/by-name/co/coze/package.nix
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "Cyphrme";
-    repo = "CozeCLI";
+    repo = "CozCLI";
     rev = "v${finalAttrs.version}";
     hash = "sha256-/Cznx5Q0a9vVrC4oAoBmAkejT1505AQzzCW/wi3itv4=";
   };
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "CLI client for Coze, a cryptographic JSON messaging specification";
     mainProgram = "coze";
-    homepage = "https://github.com/Cyphrme/CozeCLI";
+    homepage = "https://github.com/Cyphrme/CozCLI";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ qbit ];
   };
diff --git a/pkgs/by-name/de/deja/package.nix b/pkgs/by-name/de/deja/package.nix
index 13b7030f1857..a8bd5c3bbb23 100644
--- a/pkgs/by-name/de/deja/package.nix
+++ b/pkgs/by-name/de/deja/package.nix
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
   version = "0.4.2";
   __structuredAttrs = true;
   src = fetchFromGitHub {
-    owner = "Giammarco-Ferranti";
+    owner = "geo-fer";
     repo = "deja";
     tag = "v${finalAttrs.version}";
     hash = "sha256-9AzqGDZLlv5BxpuuV3JUfJxW5a2ljZakVHnegQgdO+0=";
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Predictive inline shell autosuggestions for zsh";
-    homepage = "https://github.com/Giammarco-Ferranti/deja";
+    homepage = "https://github.com/geo-fer/deja";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ tomasrivera ];
diff --git a/pkgs/by-name/de/dezoomify-rs/package.nix b/pkgs/by-name/de/dezoomify-rs/package.nix
index c2775d76fde5..75002589ae88 100644
--- a/pkgs/by-name/de/dezoomify-rs/package.nix
+++ b/pkgs/by-name/de/dezoomify-rs/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "lovasoa";
+    owner = "dezoomify";
     repo = "dezoomify-rs";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Qj+qJvCk77hDw1bNgITETONZPGuFkcVJ+rzmeJGgVAs=";
@@ -50,8 +50,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Zoomable image downloader for Google Arts & Culture, Zoomify, IIIF, and others";
-    changelog = "https://github.com/lovasoa/dezoomify-rs/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://github.com/lovasoa/dezoomify-rs/";
+    changelog = "https://github.com/dezoomify/dezoomify-rs/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/dezoomify/dezoomify-rs/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       fsagbuya
diff --git a/pkgs/by-name/en/enroll/package.nix b/pkgs/by-name/en/enroll/package.nix
index 439a3d55d738..e27c238ddb61 100644
--- a/pkgs/by-name/en/enroll/package.nix
+++ b/pkgs/by-name/en/enroll/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "enroll";
     tag = "v${finalAttrs.version}";
     hash = "sha256-/sTANgHesUJizgjIY7FR4IgwZo+Q9QWfeyvE9pHM+xI=";
@@ -32,8 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Fingerprint enrollment for COSMIC";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ marcusramberg ];
-    homepage = "https://github.com/cosmic-utils/enroll";
-    changelog = "https://github.com/cosmic-utils/enroll/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/cosmic-ext-orbit/enroll";
+    changelog = "https://github.com/cosmic-ext-orbit/enroll/releases/tag/v${finalAttrs.version}";
     mainProgram = "cosmic-utils-enroll";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ex/examine/package.nix b/pkgs/by-name/ex/examine/package.nix
index e55e7959ce1e..83baa133fd78 100644
--- a/pkgs/by-name/ex/examine/package.nix
+++ b/pkgs/by-name/ex/examine/package.nix
@@ -15,8 +15,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "2.0.0";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
-    repo = "examine";
+    owner = "cosmic-ext-orbit";
+    repo = "cosmic-ext-examine";
     tag = finalAttrs.version;
     hash = "sha256-6U8reOzeqamX/MG/mWbso+kjuZQ6cK8j9XhuEtGZ1q4=";
   };
@@ -55,9 +55,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/examine/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-ext-orbit/cosmic-ext-examine/releases/tag/${finalAttrs.version}";
     description = "System information viewer for the COSMIC Desktop";
-    homepage = "https://github.com/cosmic-utils/examine";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-examine";
     license = lib.licenses.gpl3Only;
     mainProgram = "examine";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
diff --git a/pkgs/by-name/fc/fcitx5-vinput/package.nix b/pkgs/by-name/fc/fcitx5-vinput/package.nix
index 6edd2b2328ed..171f5b6d3570 100644
--- a/pkgs/by-name/fc/fcitx5-vinput/package.nix
+++ b/pkgs/by-name/fc/fcitx5-vinput/package.nix
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   src = fetchFromGitHub {
-    owner = "fcitx5-vinput";
-    repo = "fcitx5-vinput";
+    owner = "vinput-universe";
+    repo = "vinput";
     tag = "v${finalAttrs.version}";
     hash = "sha256-T1DI9WXTWJ8pNbCa1JHbLyvbpt4oqaGtDb48cBsq89U=";
   };
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
         "Voice input addon for Fcitx5 with local and cloud ASR"
       else
         "Voice input addon for Fcitx5 with only cloud ASR";
-    homepage = "https://github.com/fcitx5-vinput/fcitx5-vinput";
+    homepage = "https://github.com/vinput-universe/vinput";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ myul ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/fi/firefox-devtools-mcp/package.nix b/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
index 3c8c163e9c76..ccbc7199c059 100644
--- a/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
+++ b/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
@@ -15,7 +15,7 @@ buildNpmPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "mozilla";
-    repo = "firefox-devtools-mcp";
+    repo = "firefox-mcp";
     tag = "v${finalAttrs.version}";
     hash = "sha256-B/BL2ou9l5wgAzvc0PiuMphYp/mRmw3c4bRsynugAKs=";
   };
@@ -48,8 +48,8 @@ buildNpmPackage (finalAttrs: {
 
       A local Firefox installation is required at runtime.
     '';
-    homepage = "https://github.com/mozilla/firefox-devtools-mcp";
-    changelog = "https://github.com/mozilla/firefox-devtools-mcp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://github.com/mozilla/firefox-mcp";
+    changelog = "https://github.com/mozilla/firefox-mcp/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = with lib.licenses; [
       mit
       asl20
diff --git a/pkgs/by-name/fo/forecast/package.nix b/pkgs/by-name/fo/forecast/package.nix
index 040eda39a892..ce99d84f42bf 100644
--- a/pkgs/by-name/fo/forecast/package.nix
+++ b/pkgs/by-name/fo/forecast/package.nix
@@ -20,8 +20,8 @@ rustPlatform.buildRustPackage {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
-    repo = "forecast";
+    owner = "cosmic-ext-orbit";
+    repo = "cosmic-ext-forecast";
     rev = "d4665408204d7a9a2cc12750f95da9189b88d8a3";
     hash = "sha256-ki+nwhs4MQ+cMi94VGOBqfdWfPD70ouLSDVIMTH1Eu8=";
   };
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     description = "Weather app written in rust and libcosmic";
-    homepage = "https://github.com/cosmic-utils/forecast";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-forecast";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       GaetanLepage
diff --git a/pkgs/by-name/gm/gmap/package.nix b/pkgs/by-name/gm/gmap/package.nix
index d4e872d0b2f0..4a6129b1cb06 100644
--- a/pkgs/by-name/gm/gmap/package.nix
+++ b/pkgs/by-name/gm/gmap/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.4.0";
 
   src = fetchFromGitHub {
-    owner = "pimarawan";
+    owner = "dmarawan";
     repo = "gmap";
     tag = "v${finalAttrs.version}";
     hash = "sha256-bHQjOZrY7tuyI7ScX+Hazkch4QtPD7bxc3+fy+HCVVs=";
@@ -41,8 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       Built for developers who live in the CLI and want quick,
       powerful insights.
     '';
-    homepage = "https://github.com/pimarawan/gmap";
-    changelog = "https://github.com/pimarawan/gmap/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/dmarawan/gmap";
+    changelog = "https://github.com/dmarawan/gmap/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yiyu ];
     mainProgram = "gmap";
diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 8a92b984e5d7..a509e387106f 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -14,12 +14,12 @@ buildGoModule {
   pname = "gvisor";
   version = "20261207.4";
 
-  # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
+  # gvisor provides a synthetic go branch (https://github.com/gvisor/gvisor/tree/go)
   # that can be used to build gvisor without bazel.
   # For updates, you should stick to the commits labeled "Merge release-** (automated)"
 
   src = fetchFromGitHub {
-    owner = "google";
+    owner = "gvisor";
     repo = "gvisor";
     rev = "dc9e2b7582b3cbebd6a7752c0adafb2d9cf0628d";
     hash = "sha256-xOvAGagncBAEXZxTuHin8Dh8pknT8Q54DHKy6E45daY=";
@@ -112,7 +112,7 @@ buildGoModule {
 
   meta = {
     description = "Application Kernel for Containers";
-    homepage = "https://github.com/google/gvisor";
+    homepage = "https://github.com/gvisor/gvisor";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ gpl ];
     platforms = [
diff --git a/pkgs/by-name/hi/hindsight-api-slim/package.nix b/pkgs/by-name/hi/hindsight-api-slim/package.nix
index 13ed9d2ff4e1..113c28f905e2 100644
--- a/pkgs/by-name/hi/hindsight-api-slim/package.nix
+++ b/pkgs/by-name/hi/hindsight-api-slim/package.nix
@@ -19,7 +19,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "vectorize-io";
+    owner = "hindsightai";
     repo = "hindsight";
     tag = "v${finalAttrs.version}";
     hash = "sha256-a02cE7GOXHuu57XBRFl9Oq5KIW0+/9dm8wo9EmY3pVw=";
@@ -128,7 +128,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       OpenAI-compatible endpoint) rather than bundling local ML models.
     '';
     homepage = "https://hindsight.vectorize.io/";
-    changelog = "https://github.com/vectorize-io/hindsight/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/hindsightai/hindsight/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ brudel ];
     mainProgram = "hindsight-api";
diff --git a/pkgs/by-name/hi/hindsight-cli/package.nix b/pkgs/by-name/hi/hindsight-cli/package.nix
index 402fa4afc8d0..c8442bdfcdb9 100644
--- a/pkgs/by-name/hi/hindsight-cli/package.nix
+++ b/pkgs/by-name/hi/hindsight-cli/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "vectorize-io";
+    owner = "hindsightai";
     repo = "hindsight";
     tag = "v${finalAttrs.version}";
     hash = "sha256-fDQmP7f7MBYgIRxwC6+5JR1ZAh+RQzCdBmoi9S1o9es=";
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Command-line client for Hindsight, a long-term memory system for AI agents";
     homepage = "https://hindsight.vectorize.io";
-    changelog = "https://github.com/vectorize-io/hindsight/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/hindsightai/hindsight/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ brudel ];
     mainProgram = "hindsight";
diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index b6b8d97042c8..b58a68fea4a3 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation rec {
   version = "26.12.1";
 
   src = fetchFromGitHub {
-    owner = "bastienwirtz";
+    owner = "homer-dashboard";
     repo = "homer";
     rev = "v${version}";
     hash = "sha256-lbiZEpodsRvTVK+vlg9QGx1w+gxIRZZe4/3MZEm8MLI=";
@@ -73,8 +73,8 @@ stdenvNoCC.mkDerivation rec {
 
   meta = {
     description = "Very simple static homepage for your server";
-    homepage = "https://github.com/bastienwirtz/homer";
-    changelog = "https://github.com/bastienwirtz/homer/releases";
+    homepage = "https://github.com/homer-dashboard/homer";
+    changelog = "https://github.com/homer-dashboard/homer/releases";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       stunkymonkey
diff --git a/pkgs/by-name/ku/kubectl-ai/package.nix b/pkgs/by-name/ku/kubectl-ai/package.nix
index 83fc62d0fdc3..42efe308c23d 100644
--- a/pkgs/by-name/ku/kubectl-ai/package.nix
+++ b/pkgs/by-name/ku/kubectl-ai/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "0.0.26";
 
   src = fetchFromGitHub {
-    owner = "GoogleCloudPlatform";
+    owner = "gke-labs";
     repo = "kubectl-ai";
     tag = "v${finalAttrs.version}";
     hash = "sha256-xWZcBTYPsVlv8pywQ12YDx2S3TQ0qXnRvoG5MAV4bdA=";
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "AI powered Kubernetes Assistant";
-    homepage = "https://github.com/GoogleCloudPlatform/kubectl-ai";
+    homepage = "https://github.com/gke-labs/kubectl-ai";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pilz ];
     mainProgram = "kubectl-ai";
diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
index 49f6d71b4c2d..0db8a2460fb5 100644
--- a/pkgs/by-name/ld/ldap-manager/package.nix
+++ b/pkgs/by-name/ld/ldap-manager/package.nix
@@ -11,7 +11,7 @@ buildGoModule (finalAttrs: {
   version = "1.9.1";
 
   src = fetchFromGitHub {
-    owner = "netresearch";
+    owner = "lufox-digital";
     repo = "ldap-manager";
     tag = "v${finalAttrs.version}";
     hash = "sha256-ptSpmvb3XwM0XmRSZ/MTAeg3kc8kZG33idv0lU9flk8=";
@@ -49,8 +49,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Web frontend that allows users to administrate their LDAP users";
-    homepage = "https://github.com/netresearch/ldap-manager";
-    changelog = "https://github.com/netresearch/ldap-manager/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/lufox-digital/ldap-manager";
+    changelog = "https://github.com/lufox-digital/ldap-manager/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ liberodark ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 9122ec942402..53c3bd0780e1 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -20,7 +20,7 @@ buildDotnetModule rec {
   version = "14.3.1";
 
   src = fetchFromGitHub {
-    owner = "rmcrackan";
+    owner = "LibationOrg";
     repo = "Libation";
     tag = "v${version}";
     hash = "sha256-hbVfGwtrU37eLq5pBa4CVE1KN0KeE0XXyu67LLlfFAY=";
@@ -79,9 +79,9 @@ buildDotnetModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/rmcrackan/Libation/releases/tag/v${version}";
+    changelog = "https://github.com/LibationOrg/Libation/releases/tag/v${version}";
     description = "Audible audiobook manager";
-    homepage = "https://github.com/rmcrackan/Libation";
+    homepage = "https://github.com/LibationOrg/Libation";
     license = lib.licenses.gpl3Plus;
     mainProgram = "libation";
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/ma/mailcraft/package.nix b/pkgs/by-name/ma/mailcraft/package.nix
index ea2366633cae..f6f25d2fb713 100644
--- a/pkgs/by-name/ma/mailcraft/package.nix
+++ b/pkgs/by-name/ma/mailcraft/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "UCS-Care-Group";
+    owner = "UCSLabs";
     repo = "mailcraft";
     tag = "v${finalAttrs.version}";
     hash = "sha256-PIZQs+PaNnEcSjnCrU17/r3uU5wDMQayW/dBAqfSpI0=";
@@ -79,8 +79,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Mail, calendar and contacts client for Microsoft 365, Outlook.com and IMAP";
-    homepage = "https://github.com/UCS-Care-Group/mailcraft";
-    changelog = "https://github.com/UCS-Care-Group/mailcraft/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/UCSLabs/mailcraft";
+    changelog = "https://github.com/UCSLabs/mailcraft/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; mit;
     maintainers = with lib.maintainers; [ cleboost ];
     mainProgram = "mailcraft";
diff --git a/pkgs/by-name/mc/mcontrolcenter/package.nix b/pkgs/by-name/mc/mcontrolcenter/package.nix
index bccafd9ed5aa..461186226df9 100644
--- a/pkgs/by-name/mc/mcontrolcenter/package.nix
+++ b/pkgs/by-name/mc/mcontrolcenter/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.5.1";
 
   src = fetchFromGitHub {
-    owner = "dmitry-s93";
+    owner = "MControlSuite";
     repo = "MControlCenter";
     rev = finalAttrs.version;
     hash = "sha256-uWxEWLb2QOZlJ1d3LbORCc81kILB9N+0bzr+xzHAa7Y=";
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://github.com/dmitry-s93/MControlCenter";
+    homepage = "https://github.com/MControlSuite/MControlCenter";
     description = "Tool to change the settings of MSI laptops running Linux";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/me/mev-boost/package.nix b/pkgs/by-name/me/mev-boost/package.nix
index f05b31517e35..a1546b3f7eb4 100644
--- a/pkgs/by-name/me/mev-boost/package.nix
+++ b/pkgs/by-name/me/mev-boost/package.nix
@@ -8,7 +8,7 @@ buildGoModule (finalAttrs: {
   pname = "mev-boost";
   version = "1.12";
   src = fetchFromGitHub {
-    owner = "flashbots";
+    owner = "PBS-Foundation";
     repo = "mev-boost";
     rev = "v${finalAttrs.version}";
     hash = "sha256-ZGeY3iNsOdAso7aMv0XMm1x2EhR8lz27joGIsz40Ibc=";
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Ethereum block-building middleware";
-    homepage = "https://github.com/flashbots/mev-boost";
+    homepage = "https://github.com/PBS-Foundation/mev-boost";
     license = lib.licenses.mit;
     mainProgram = "mev-boost";
     maintainers = with lib.maintainers; [ ekimber ];
diff --git a/pkgs/by-name/ni/ni/package.nix b/pkgs/by-name/ni/ni/package.nix
index adc85adab3f6..f62c48ba3ac7 100644
--- a/pkgs/by-name/ni/ni/package.nix
+++ b/pkgs/by-name/ni/ni/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "30.6.0";
 
   src = fetchFromGitHub {
-    owner = "antfu-collective";
+    owner = "made-in-common";
     repo = "ni";
     tag = "v${finalAttrs.version}";
     hash = "sha256-yeaE2c/B9u1dCcbZt1Ap2slypI/mfBAPgILoLF4ndqg=";
@@ -70,8 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Use the right package manager";
-    homepage = "https://github.com/antfu-collective/ni";
-    changelog = "https://github.com/antfu-collective/ni/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/made-in-common/ni";
+    changelog = "https://github.com/made-in-common/ni/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
     mainProgram = "ni";
diff --git a/pkgs/by-name/no/novalist/package.nix b/pkgs/by-name/no/novalist/package.nix
index 50e20148fb16..209dfeb46052 100644
--- a/pkgs/by-name/no/novalist/package.nix
+++ b/pkgs/by-name/no/novalist/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "Drommedhar";
+    owner = "Novalist-Project";
     repo = "novalist-official";
     tag = "v${finalAttrs.version}";
     hash = "sha256-U+nbu659JzOC/coBfGQ5o4sK18Ty+dR5OuYb3pr3FmA=";
@@ -156,8 +156,8 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "Offline-first desktop application for writing novels";
-    homepage = "https://github.com/Drommedhar/novalist-official";
-    changelog = "https://github.com/Drommedhar/novalist-official/blob/v${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://github.com/Novalist-Project/novalist-official";
+    changelog = "https://github.com/Novalist-Project/novalist-official/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ qf0xb ];
     mainProgram = "novalist";
diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
index b52cb461dcc2..a143d84d4fe6 100644
--- a/pkgs/by-name/nt/ntpd-rs/package.nix
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -16,8 +16,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.9.0";
 
   src = fetchFromGitHub {
-    owner = "pendulum-project";
-    repo = "ntpd-rs";
+    owner = "trifectatechfoundation";
+    repo = "statime";
     tag = "v${finalAttrs.version}";
     hash = "sha256-LGjG2wO6/CXgpYnGzWY4r0KWs/rXKxZfxmWeGHdNbVI=";
   };
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   # These fail based on timestamp issues with bundled certificates
-  # See https://github.com/NixOS/nixpkgs/issues/497682 & https://github.com/pendulum-project/ntpd-rs/pull/2133
+  # See https://github.com/NixOS/nixpkgs/issues/497682 & https://github.com/trifectatechfoundation/statime/pull/2133
   checkFlags = map (t: "--skip=${t}") [
     "daemon::keyexchange::tests::key_exchange_connection_limiter"
     "daemon::keyexchange::tests::key_exchange_roundtrip_with_port_server"
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Full-featured implementation of the Network Time Protocol";
     homepage = "https://tweedegolf.nl/en/pendulum";
-    changelog = "https://github.com/pendulum-project/ntpd-rs/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/trifectatechfoundation/statime/blob/v${finalAttrs.version}/CHANGELOG.md";
     license =
       with lib.licenses;
       OR [
diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index 4a2a89ebd283..e4c6e2a2c94a 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.0.116";
 
   src = fetchFromGitHub {
-    owner = "NVIDIA";
+    owner = "ai-openshell";
     repo = "OpenShell";
     tag = "v${finalAttrs.version}";
     hash = "sha256-9YOAkBPFBOhvc3s/0jl0yphjwblONB6rTZXosIydCIg=";
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    changelog = "https://github.com/NVIDIA/OpenShell/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ai-openshell/openshell/releases/tag/v${finalAttrs.version}";
     description = "The safe, private runtime for autonomous AI agents.";
     homepage = "https://docs.nvidia.com/openshell/index.html";
     license = lib.licenses.asl20;
diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index 29ee931f6960..dc10e8a3ede1 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.4.1";
 
   src = fetchFromGitHub {
-    owner = "meta";
+    owner = "pyrefly-org";
     repo = "pyrefly";
     tag = finalAttrs.version;
     hash = "sha256-hzHMT9xZnBT8tYt7JeJd4dglCKmOc/2sfJmPHI2o4uU=";
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Fast type checker and IDE for Python";
-    homepage = "https://github.com/meta/pyrefly";
+    homepage = "https://github.com/pyrefly-org/pyrefly";
     license = lib.licenses.mit;
     mainProgram = "pyrefly";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index 9f2d75e68fcd..c3e729f7b0bb 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   src = fetchFromGitHub {
-    owner = "linux-msm";
+    owner = "qualcomm";
     repo = "qdl";
     tag = "v${finalAttrs.version}";
     hash = "sha256-0ZlvD81tP+IvfWFGut5f257hgIs9PDdis9gE3QMwGMo=";
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/linux-msm/qdl";
+    homepage = "https://github.com/qualcomm/qdl";
     description = "Tool for flashing images to Qualcomm devices";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
index 6ca5c300d1c5..7d33afb80574 100644
--- a/pkgs/by-name/qu/quick-webapps/package.nix
+++ b/pkgs/by-name/qu/quick-webapps/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.0.2";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "web-apps";
     tag = finalAttrs.version;
     hash = "sha256-yd4lALm7eG4NxrvaduZC1SZEE83j/nRsG2ufrfUMJJM=";
@@ -57,7 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Web App Manager for the COSMIC desktop";
-    homepage = "https://github.com/cosmic-utils/web-apps";
+    homepage = "https://github.com/cosmic-ext-orbit/web-apps";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ pluiedev ];
diff --git a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
index cd5aece5bd73..41b16a02ab93 100644
--- a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "tgeorgiadis";
+    owner = "QuiverLauncher";
     repo = "quiver-launcher";
     tag = "v${finalAttrs.version}";
     hash = "sha256-xCIzcmq/OcHfg/NzF53fmtaO1SSDYfyDH5PeN/734C8=";
@@ -110,7 +110,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       `programs.appimage.binfmt = true;` to run them through appimage-run.
     '';
     homepage = "https://quiverlauncher.com";
-    changelog = "https://github.com/tgeorgiadis/quiver-launcher/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/QuiverLauncher/quiver-launcher/releases/tag/${finalAttrs.src.tag}";
     license =
       with lib.licenses;
       AND [
diff --git a/pkgs/by-name/ra/rayforge/package.nix b/pkgs/by-name/ra/rayforge/package.nix
index 208573b005ee..3b86c8155dbc 100644
--- a/pkgs/by-name/ra/rayforge/package.nix
+++ b/pkgs/by-name/ra/rayforge/package.nix
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "barebaric";
+    owner = "rayforge-org";
     repo = "rayforge";
     tag = finalAttrs.version;
     hash = "sha256-7aWfU73PipmHkovCZEyBIK+CV3PAGGP/yKmTaYnDqrY=";
@@ -126,8 +126,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "2D CAD and G-code sender for laser cutters and engravers";
-    homepage = "https://github.com/barebaric/rayforge";
-    changelog = "https://github.com/barebaric/rayforge/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/rayforge-org/rayforge";
+    changelog = "https://github.com/rayforge-org/rayforge/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "rayforge";
     maintainers = with lib.maintainers; [ kanagawamarcos ];
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index daa8a181f04e..3b4decab137c 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -25,7 +25,7 @@ buildDotnetModule (finalAttrs: {
   version = "2026.21";
 
   src = fetchFromGitHub {
-    owner = "sourcegit-scm";
+    owner = "sourcegit-org";
     repo = "sourcegit";
     tag = "v${finalAttrs.version}";
     hash = "sha256-QKelsfqnmK3q0wnXgkB4UtK9eWRlbE3xJiGf+pwW6bw=";
@@ -116,9 +116,9 @@ buildDotnetModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/sourcegit-scm/sourcegit/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/sourcegit-org/sourcegit/releases/tag/${finalAttrs.src.tag}";
     description = "Free & OpenSource GUI client for GIT users";
-    homepage = "https://github.com/sourcegit-scm/sourcegit";
+    homepage = "https://github.com/sourcegit-org/sourcegit";
     license = lib.licenses.mit;
     mainProgram = "SourceGit";
     maintainers = with lib.maintainers; [ tomasajt ];
diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 67509a9491c8..9d9102314f15 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -104,7 +104,7 @@ stdenv'.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   src = fetchFromGitHub {
-    owner = "LizardByte";
+    owner = "SunshineStream";
     repo = "Sunshine";
     tag = "v${finalAttrs.version}";
     hash = "sha256-HqbswLvX/UiY3nOwxSesBMqnFAF0zKP1ueE6PwDtTNs=";
@@ -332,7 +332,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Game stream host for Moonlight";
-    homepage = "https://github.com/LizardByte/Sunshine";
+    homepage = "https://github.com/SunshineStream/Sunshine";
     license = lib.licenses.gpl3Only;
     mainProgram = "sunshine";
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/ta/tasks/package.nix b/pkgs/by-name/ta/tasks/package.nix
index b625785d9dad..92181c5160e8 100644
--- a/pkgs/by-name/ta/tasks/package.nix
+++ b/pkgs/by-name/ta/tasks/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ext-tasks";
     tag = finalAttrs.version;
     hash = "sha256-oveTKgALyB/igXnw3REA1BmRq5K6pF5nh5v2Gb+oNj8=";
@@ -54,9 +54,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/cosmic-ext-tasks/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-ext-orbit/cosmic-ext-tasks/releases/tag/${finalAttrs.version}";
     description = "Simple task management application for the COSMIC desktop";
-    homepage = "https://github.com/cosmic-utils/cosmic-ext-tasks";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-tasks";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       GaetanLepage
diff --git a/pkgs/by-name/ta/taze/package.nix b/pkgs/by-name/ta/taze/package.nix
index ea66e1aa935f..79f6d9f1b782 100644
--- a/pkgs/by-name/ta/taze/package.nix
+++ b/pkgs/by-name/ta/taze/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "21.3.0";
 
   src = fetchFromGitHub {
-    owner = "antfu-collective";
+    owner = "made-in-common";
     repo = "taze";
     tag = "v${finalAttrs.version}";
     hash = "sha256-ZKA1b8r/THz+0+TZ31oT11gq9JryB7yM0KT6zu3umQQ=";
@@ -63,8 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Modern cli tool that keeps your deps fresh";
-    homepage = "https://github.com/antfu-collective/taze";
-    changelog = "https://github.com/antfu-collective/taze/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/made-in-common/taze";
+    changelog = "https://github.com/made-in-common/taze/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
     mainProgram = "taze";
diff --git a/pkgs/by-name/to/todoist-cli/package.nix b/pkgs/by-name/to/todoist-cli/package.nix
index 239879f5a12b..d90b3c6e167a 100644
--- a/pkgs/by-name/to/todoist-cli/package.nix
+++ b/pkgs/by-name/to/todoist-cli/package.nix
@@ -10,7 +10,7 @@ buildNpmPackage rec {
   version = "5.8.4";
 
   src = fetchFromGitHub {
-    owner = "Doist";
+    owner = "todoist";
     repo = "todoist-cli";
     rev = "v${version}";
     sha256 = "sha256-9jRTxFTRysq78feQ3bnNS0bUvnn+dtiMZzUnNR36VTM=";
@@ -28,7 +28,7 @@ buildNpmPackage rec {
 
   meta = {
     description = "A command-line interface for Todoist";
-    homepage = "https://github.com/Doist/todoist-cli";
+    homepage = "https://github.com/todoist/todoist-cli";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ joaosreis ];
     mainProgram = "td";
diff --git a/pkgs/by-name/wa/watson/package.nix b/pkgs/by-name/wa/watson/package.nix
index a587e2024581..9b37e466c304 100644
--- a/pkgs/by-name/wa/watson/package.nix
+++ b/pkgs/by-name/wa/watson/package.nix
@@ -12,17 +12,17 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "jmaupetit";
     repo = "Watson";
     rev = finalAttrs.version;
     sha256 = "sha256-/AASYeMkt18KPJljAjNPRYOpg/T5xuM10LJq4LrFD0g=";
   };
 
   patches = [
-    # https://github.com/jazzband/Watson/pull/473
+    # https://github.com/jmaupetit/Watson/pull/473
     (fetchpatch {
       name = "fix-completion.patch";
-      url = "https://github.com/jazzband/Watson/commit/43ad061a981eb401c161266f497e34df891a5038.patch";
+      url = "https://github.com/jmaupetit/Watson/commit/43ad061a981eb401c161266f497e34df891a5038.patch";
       sha256 = "sha256-v8/asP1wooHKjyy9XXB4Rtf6x+qmGDHpRoHEne/ZCxc=";
     })
   ];
@@ -54,7 +54,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "watson" ];
 
   meta = {
-    homepage = "https://github.com/jazzband/Watson";
+    homepage = "https://github.com/jmaupetit/Watson";
     description = "Wonderful CLI to track your time";
     mainProgram = "watson";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/ye/yek/package.nix b/pkgs/by-name/ye/yek/package.nix
index 74ade57d372d..184f3a3bab02 100644
--- a/pkgs/by-name/ye/yek/package.nix
+++ b/pkgs/by-name/ye/yek/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage {
   version = version;
 
   src = fetchFromGitHub {
-    owner = "mohsen1";
+    owner = "prooflinedev";
     repo = "yek";
     tag = "v${version}";
     hash = "sha256-lNPao/jqdRcxj9tVGwmJC5GDxV+HOsq/hACLxQy/YTU=";
@@ -53,8 +53,8 @@ rustPlatform.buildRustPackage {
     longDescription = ''
       Tool to read text-based files, chunk them, and serialize them for LLM consumption.
     '';
-    homepage = "https://github.com/mohsen1/yek";
-    changelog = "https://github.com/mohsen1/yek/releases/tag/v${version}";
+    homepage = "https://github.com/prooflinedev/yek";
+    changelog = "https://github.com/prooflinedev/yek/releases/tag/v${version}";
     license = lib.licenses.mit;
     mainProgram = "yek";
     maintainers = with lib.maintainers; [ louis-thevenet ];
diff --git a/pkgs/development/python-modules/actron-neo-api/default.nix b/pkgs/development/python-modules/actron-neo-api/default.nix
index 57782bdd2f7f..47d29f062a71 100644
--- a/pkgs/development/python-modules/actron-neo-api/default.nix
+++ b/pkgs/development/python-modules/actron-neo-api/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "kclif9";
-    repo = "actronneoapi";
+    repo = "ActronAirAPI";
     tag = "v${finalAttrs.version}";
     hash = "sha256-H4pT6gQXsjuM3fTQ1VUvg9HpZwlaAH+sTth2l2fE4yo=";
   };
@@ -42,9 +42,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    changelog = "https://github.com/kclif9/actronneoapi/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/kclif9/ActronAirAPI/releases/tag/${finalAttrs.src.tag}";
     description = "Communicate with Actron Air systems via the Actron Neo API";
-    homepage = "https://github.com/kclif9/actronneoapi";
+    homepage = "https://github.com/kclif9/ActronAirAPI";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.dotlambda ];
   };
diff --git a/pkgs/development/python-modules/biocommons-seqrepo/default.nix b/pkgs/development/python-modules/biocommons-seqrepo/default.nix
index 18b7cc64069b..2169b09621c7 100644
--- a/pkgs/development/python-modules/biocommons-seqrepo/default.nix
+++ b/pkgs/development/python-modules/biocommons-seqrepo/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "biocommons";
-    repo = "biocommons.seqrepo";
+    repo = "seqrepo";
     tag = finalAttrs.version;
     hash = "sha256-JQHKBojoXbVl74JP6xfe7p/CDhf1KzWo066R7Hy6K6Q=";
   };
@@ -72,7 +72,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    changelog = "https://github.com/biocommons/biocommons.seqrepo/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/biocommons/seqrepo/releases/tag/${finalAttrs.src.tag}";
     description = "Python package for storing and reading a local collection of biological sequences";
     homepage = "https://biocommons.org/en/latest/";
     license = lib.licenses.asl20;
diff --git a/pkgs/development/python-modules/django-embed-video/default.nix b/pkgs/development/python-modules/django-embed-video/default.nix
index 01567615268a..0976aa5491bc 100644
--- a/pkgs/development/python-modules/django-embed-video/default.nix
+++ b/pkgs/development/python-modules/django-embed-video/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-embed-video";
     tag = finalAttrs.version;
     hash = "sha256-aftT558x/ffbfotzPfmG2ByDBlvV4m36XD7WMzRIBXw=";
@@ -42,8 +42,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Django app for easy embedding YouTube and Vimeo videos and music from SoundCloud";
-    homepage = "https://github.com/jazzband/django-embed-video";
-    changelog = "https://github.com/jazzband/django-embed-video/blog/${finalAttrs.src.rev}/CHANGES.rst";
+    homepage = "https://github.com/django-commons/django-embed-video";
+    changelog = "https://github.com/django-commons/django-embed-video/blog/${finalAttrs.src.rev}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ grindhold ];
   };
diff --git a/pkgs/development/python-modules/django-ical/default.nix b/pkgs/development/python-modules/django-ical/default.nix
index 2c1965131389..df748c2e2bb1 100644
--- a/pkgs/development/python-modules/django-ical/default.nix
+++ b/pkgs/development/python-modules/django-ical/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-ical";
     tag = finalAttrs.version;
     hash = "sha256-gV5jFuUB/Yd6q8Q3F8zfZQ01JdJ29CxF+Rn3fK+KkAg=";
@@ -49,8 +49,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "iCal feeds for Django based on Django's syndication feed framework";
-    homepage = "https://github.com/jazzband/django-ical";
-    changelog = "https://github.com/jazzband/django-ical/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    homepage = "https://github.com/django-commons/django-ical";
+    changelog = "https://github.com/django-commons/django-ical/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kurogeek ];
   };
diff --git a/pkgs/development/python-modules/django-model-utils/default.nix b/pkgs/development/python-modules/django-model-utils/default.nix
index 04260922907b..952334de642c 100644
--- a/pkgs/development/python-modules/django-model-utils/default.nix
+++ b/pkgs/development/python-modules/django-model-utils/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-model-utils";
     tag = version;
     hash = "sha256-iRtTYXsgD8NYG3k9ZWAr2Nwazo3HUa6RgdbMeDxc7NI=";
@@ -28,9 +28,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "model_utils" ];
 
   meta = {
-    homepage = "https://github.com/jazzband/django-model-utils";
+    homepage = "https://github.com/django-commons/django-model-utils";
     description = "Django model mixins and utilities";
-    changelog = "https://github.com/jazzband/django-model-utils/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/django-commons/django-model-utils/blob/${version}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/django-recurrence/default.nix b/pkgs/development/python-modules/django-recurrence/default.nix
index 26f8090cd52f..b7a66323becf 100644
--- a/pkgs/development/python-modules/django-recurrence/default.nix
+++ b/pkgs/development/python-modules/django-recurrence/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-recurrence";
     tag = finalAttrs.version;
     hash = "sha256-Hw9QebQuQfhooa6rhJ1+y7DTgPgaVF9kZzQ9H7NshmM=";
@@ -40,8 +40,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Utility for working with recurring dates in Django";
-    homepage = "https://github.com/jazzband/django-recurrence";
-    changelog = "https://github.com/jazzband/django-recurrence/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    homepage = "https://github.com/django-commons/django-recurrence";
+    changelog = "https://github.com/django-commons/django-recurrence/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ kurogeek ];
   };
diff --git a/pkgs/development/python-modules/django-taggit/default.nix b/pkgs/development/python-modules/django-taggit/default.nix
index 0975912cfb41..21506653e1fb 100644
--- a/pkgs/development/python-modules/django-taggit/default.nix
+++ b/pkgs/development/python-modules/django-taggit/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-taggit";
     tag = version;
     hash = "sha256-QLJhO517VONuf+8rrpZ6SXMP/WWymOIKfd4eyviwCsU=";
@@ -39,8 +39,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Simple tagging for django";
-    homepage = "https://github.com/jazzband/django-taggit";
-    changelog = "https://github.com/jazzband/django-taggit/blob/${version}/CHANGELOG.rst";
+    homepage = "https://github.com/django-commons/django-taggit";
+    changelog = "https://github.com/django-commons/django-taggit/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
   };
 }
diff --git a/pkgs/development/python-modules/html-sanitizer/default.nix b/pkgs/development/python-modules/html-sanitizer/default.nix
index a25d453f9071..2cd9b721637b 100644
--- a/pkgs/development/python-modules/html-sanitizer/default.nix
+++ b/pkgs/development/python-modules/html-sanitizer/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "matthiask";
+    owner = "feincms";
     repo = "html-sanitizer";
     tag = finalAttrs.version;
     hash = "sha256-FMkFYqSTMly1iNA6an3ILcKRJRU8l04pB2ksUoSNg9Q=";
@@ -43,8 +43,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Allowlist-based and very opinionated HTML sanitizer";
-    homepage = "https://github.com/matthiask/html-sanitizer";
-    changelog = "https://github.com/matthiask/html-sanitizer/blob/${finalAttrs.version}/CHANGELOG.rst";
+    homepage = "https://github.com/feincms/html-sanitizer";
+    changelog = "https://github.com/feincms/html-sanitizer/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/iometer/default.nix b/pkgs/development/python-modules/iometer/default.nix
index 7a052b52c6b5..8c9336815c04 100644
--- a/pkgs/development/python-modules/iometer/default.nix
+++ b/pkgs/development/python-modules/iometer/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "energy-smart-control";
+    owner = "iometer-smart-meter";
     repo = "iometer.py";
     tag = "v${finalAttrs.version}";
     hash = "sha256-qXzj0aZrbca2q/KE+yS6aQ9N6tT5u6Siq/hvSCeYoAY=";
@@ -47,9 +47,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    changelog = "https://github.com/energy-smart-control/iometer.py/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/iometer-smart-meter/iometer.py/releases/tag/${finalAttrs.src.tag}";
     description = "Python client for interacting with IOmeter devices over HTTP";
-    homepage = "https://github.com/energy-smart-control/iometer.py";
+    homepage = "https://github.com/iometer-smart-meter/iometer.py";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/ome-zarr/default.nix b/pkgs/development/python-modules/ome-zarr/default.nix
index 3f7097f19edf..4e022a0815ae 100644
--- a/pkgs/development/python-modules/ome-zarr/default.nix
+++ b/pkgs/development/python-modules/ome-zarr/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ome";
+    owner = "ome-zarr-py";
     repo = "ome-zarr-py";
     tag = "v${finalAttrs.version}";
     hash = "sha256-cuvPlPvhCoivMPpesARnc0+fUqwxjeHyZ2E1e1iHUb8=";
@@ -96,7 +96,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Implementation of next-generation file format (NGFF) specifications for storing bioimaging data in the cloud";
     homepage = "https://pypi.org/project/ome-zarr";
-    changelog = "https://github.com/ome/ome-zarr-py/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/ome-zarr-py/ome-zarr-py/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.bcdarwin ];
     mainProgram = "ome_zarr";
diff --git a/pkgs/development/python-modules/pyduotecno/default.nix b/pkgs/development/python-modules/pyduotecno/default.nix
index daf4c4b3b4b0..7397f8a4b3bb 100644
--- a/pkgs/development/python-modules/pyduotecno/default.nix
+++ b/pkgs/development/python-modules/pyduotecno/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Cereal2nd";
+    owner = "duotecno-ha";
     repo = "pyDuotecno";
     tag = version;
     hash = "sha256-t0/CIo2vqhyUM2yLzxAAzk8f39n9taGwEZSTOfJr2XU=";
@@ -33,8 +33,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to interact with Duotecno IP interfaces";
-    homepage = "https://github.com/Cereal2nd/pyDuotecno";
-    changelog = "https://github.com/Cereal2nd/pyDuotecno/releases/tag/${version}";
+    homepage = "https://github.com/duotecno-ha/pyDuotecno";
+    changelog = "https://github.com/duotecno-ha/pyDuotecno/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/raygeo/default.nix b/pkgs/development/python-modules/raygeo/default.nix
index 4d468f93dfc3..1669e0360faa 100644
--- a/pkgs/development/python-modules/raygeo/default.nix
+++ b/pkgs/development/python-modules/raygeo/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "barebaric";
+    owner = "rayforge-org";
     repo = "raygeo";
     tag = "v${finalAttrs.version}";
     hash = "sha256-eTUM9mgt02i3e2g9kIaHCtPtetkSBGtBeMniwP/GH5U=";
@@ -64,8 +64,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "High-performance 2D/3D geometry library backed by Rust";
-    homepage = "https://github.com/barebaric/raygeo";
-    changelog = "https://github.com/barebaric/raygeo/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/rayforge-org/raygeo";
+    changelog = "https://github.com/rayforge-org/raygeo/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kanagawamarcos ];
   };
diff --git a/pkgs/development/python-modules/th1/default.nix b/pkgs/development/python-modules/th1/default.nix
index 677cef8a8bca..6939ff79c302 100644
--- a/pkgs/development/python-modules/th1/default.nix
+++ b/pkgs/development/python-modules/th1/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "yifeikong";
+    owner = "lexiforest";
     repo = "th1";
     rev = "efa682bd37c668ae00d2225deb753e01f6cd1406";
     hash = "sha256-fz5EFPO5UPPbFnqe4wE1y2lIROPByse9awyBa49o8ZE=";
@@ -34,7 +34,7 @@ buildPythonPackage {
 
   meta = {
     description = "TLS and HTTP signature and fingerprint library";
-    homepage = "https://github.com/yifeikong/th1";
+    homepage = "https://github.com/lexiforest/th1";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/todoist-api-python/default.nix b/pkgs/development/python-modules/todoist-api-python/default.nix
index 0f483d6bc3aa..0c7b4a39cf75 100644
--- a/pkgs/development/python-modules/todoist-api-python/default.nix
+++ b/pkgs/development/python-modules/todoist-api-python/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Doist";
+    owner = "todoist";
     repo = "todoist-api-python";
     tag = "v${version}";
     hash = "sha256-rZKmDnVkIFX573bcvj8F9KTALBbX1y+E9NZHwKoGjDk=";
@@ -41,8 +41,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library for the Todoist REST API";
-    homepage = "https://github.com/Doist/todoist-api-python";
-    changelog = "https://github.com/Doist/todoist-api-python/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/todoist/todoist-api-python";
+    changelog = "https://github.com/todoist/todoist-api-python/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/toktok-rs/default.nix b/pkgs/development/python-modules/toktok-rs/default.nix
index 89687d5bb90c..32e442406366 100644
--- a/pkgs/development/python-modules/toktok-rs/default.nix
+++ b/pkgs/development/python-modules/toktok-rs/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "vectorize-io";
+    owner = "hindsightai";
     repo = "toktok";
     tag = "v${finalAttrs.version}";
     hash = "sha256-ph1HwKeLY+5KKHq7d0m2PLuOhzQpA/0hae/9UbIt6Kw=";
@@ -63,8 +63,8 @@ buildPythonPackage (finalAttrs: {
       with the vocabulary tables compiled into the extension module so
       nothing is downloaded at import time.
     '';
-    homepage = "https://github.com/vectorize-io/toktok";
-    changelog = "https://github.com/vectorize-io/toktok/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/hindsightai/toktok";
+    changelog = "https://github.com/hindsightai/toktok/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ brudel ];
   };
diff --git a/pkgs/development/python-modules/unicodedata2/default.nix b/pkgs/development/python-modules/unicodedata2/default.nix
index d35f1fe0609d..5973a0bc67f8 100644
--- a/pkgs/development/python-modules/unicodedata2/default.nix
+++ b/pkgs/development/python-modules/unicodedata2/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "mikekap";
+    owner = "fonttools";
     repo = "unicodedata2";
     tag = finalAttrs.version;
     hash = "sha256-om+IJCVGuXA91RuweViW46scTX8TLa6dQeFo/pEhLzY=";
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Backport and updates for the unicodedata module";
-    homepage = "https://github.com/mikekap/unicodedata2";
+    homepage = "https://github.com/fonttools/unicodedata2";
     changelog = "https://github.com/fonttools/unicodedata2/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sternenseemann ];
diff --git a/pkgs/development/python-modules/wtforms/3_3.nix b/pkgs/development/python-modules/wtforms/3_3.nix
index b73bad7f1a9e..512a1d8104e5 100644
--- a/pkgs/development/python-modules/wtforms/3_3.nix
+++ b/pkgs/development/python-modules/wtforms/3_3.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "wtforms";
+    owner = "pallets-eco";
     repo = "wtforms";
     tag = finalAttrs.version;
     hash = "sha256-4UmvzAcEt+dsXLGfAHgG/uN4QEh9uQvMgrjWJn65wIE=";
@@ -51,8 +51,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Flexible forms validation and rendering library for Python";
-    homepage = "https://github.com/wtforms/wtforms";
-    changelog = "https://github.com/wtforms/wtforms/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    homepage = "https://github.com/pallets-eco/wtforms";
+    changelog = "https://github.com/pallets-eco/wtforms/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.bsd3;
   };
 })
diff --git a/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix
index f3e7fd0a7157..88dbc90f7759 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix
@@ -11,7 +11,7 @@ mkTclDerivation {
   version = "0.5.0";
 
   src = fetchFromGitHub {
-    owner = "mpcjanssen";
+    owner = "dbohdan";
     repo = "tcl-fcgi";
     rev = "62452dbf3177ba9458fbb42457834ca77bdf5a82";
     hash = "sha256-RLuV4ARmGWCJTmhs7DbMWENQGj3d5ZXWb821WrgG0qA=";
@@ -27,7 +27,7 @@ mkTclDerivation {
   '';
 
   meta = {
-    homepage = "https://github.com/mpcjanssen/tcl-fcgi";
+    homepage = "https://github.com/dbohdan/tcl-fcgi";
     description = "Tcl interface for the FastCGI protocol";
     license = lib.licenses.bsd2;
     platforms = tclx.meta.platforms;

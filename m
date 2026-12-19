From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/52] home-assistant-custom-lovelace-modules.apexcharts-card: 2.2.4 -> 3.2.0-dev.4
Date: Sat, 19 Dec 2026 22:24:18 +0000
Message-ID: <604828.patch.233d4c8284c8@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/233d4c8284c823770a104d98cf9c35b612420a12
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RomRider/apexcharts-card/compare/v2.2.4...v3.2.0-dev.4

Changelog: https://github.com/RomRider/apexcharts-card/blob/v3.2.0-dev.4/CHANGELOG.md
---
 .../custom-lovelace-modules/apexcharts-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
index 5ae69f19dbf1..30fd9b3df08f 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "apexcharts-card";
-  version = "2.2.4";
+  version = "3.2.0-dev.4";
 
   src = fetchFromGitHub {
     owner = "RomRider";
     repo = "apexcharts-card";
     rev = "v${version}";
-    hash = "sha256-wsd8609e/T3Q7NgpgJSQCth8wsObxvtimUvVe8giBxs=";
+    hash = "sha256-M/7QuI1GHOsyZgM73MUF1oPx74M8S9ws2vfl+1XyWFQ=";
   };
 
-  npmDepsHash = "sha256-mdVLudInGfHXvz6NVzifGAOOA3wpOB4Czbjxsa+sEyQ=";
+  npmDepsHash = "sha256-87I3g+mHhE5Ltxshwg1vUW6sLlMRXGs9zRExwAbj/6A=";
 
   installPhase = ''
     runHook preInstall

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/54] home-assistant-custom-components.waste_collection_schedule: 2.36.0 -> 2.37.2
Date: Sat, 19 Dec 2026 22:24:14 +0000
Message-ID: <604828.patch.b4ca198a6212@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/b4ca198a62125723eb91e064c6edb15d31d00e30
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222414.LEId9-crC9GHAqF5azD98AadQeXFEZE4uFPSf0rGe04@z>

Diff: https://github.com/mampfes/hacs_waste_collection_schedule/compare/v2.36.0...v2.37.2

Changelog: https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/v2.37.2
---
 .../custom-components/waste_collection_schedule/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
index b3db21acf9ba..ad068b77ba2b 100644
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -20,13 +20,13 @@
 buildHomeAssistantComponent rec {
   owner = "mampfes";
   domain = "waste_collection_schedule";
-  version = "2.36.0";
+  version = "2.37.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hacs_waste_collection_schedule";
     tag = "v${version}";
-    hash = "sha256-uCWvglnDeJ4/QE1+gnLqM4i6tb5XVb7aQDQC3xOZjfg=";
+    hash = "sha256-cYUmF19K0KiwFiGfru2TwAaLrhCSvad1PrZgntKvfJI=";
   };
 
   dependencies = [

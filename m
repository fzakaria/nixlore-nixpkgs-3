From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/54] home-assistant-custom-components.poise: 0.196.2 -> 0.198.0
Date: Sat, 19 Dec 2026 22:24:13 +0000
Message-ID: <604828.patch.853ad26371a9@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/853ad26371a94e31e59aae93f844c2b63e8c4253
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222413.FUFBkvJOkNPECTQCZKAazYV2MPSCscMvrLHqLuurMcM@z>

Diff: https://github.com/Ecronika/poise-thermostat/compare/v0.196.2...v0.198.0

Changelog: https://github.com/Ecronika/poise-thermostat/releases/tag/v0.198.0
---
 .../home-assistant/custom-components/poise/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/poise/package.nix b/pkgs/servers/home-assistant/custom-components/poise/package.nix
index 71e0243dc678..c09da482703a 100644
--- a/pkgs/servers/home-assistant/custom-components/poise/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/poise/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "Ecronika";
   domain = "poise";
-  version = "0.196.2";
+  version = "0.198.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "poise-thermostat";
     tag = "v${version}";
-    hash = "sha256-DTHuUDxcbiKEbYlJYuy3+C/b5JHaLTaDXcb/Fwxo7F8=";
+    hash = "sha256-EagduhRKRzdkzfV6iopo0iuoGuffv6ZDEbnU6tRKIz8=";
   };
 
   nativeCheckInputs = [

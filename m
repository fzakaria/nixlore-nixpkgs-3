From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/55] home-assistant-custom-components.better_thermostat: 2.0.0 -> 2.0.1
Date: Sat, 19 Dec 2026 22:23:55 +0000
Message-ID: <604828.patch.7716348a8bc3@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/7716348a8bc332caeff180a349b418efa2565736
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222355.PL5BBnN1DOFxA7_mM1dnLSdt1jNZq40XE4Y6wJxNmow@z>

Diff: https://github.com/KartoffelToby/better_thermostat/compare/2.0.0...2.0.1

Changelog: https://github.com/KartoffelToby/better_thermostat/releases/tag/2.0.1
---
 .../custom-components/better_thermostat/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix b/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
index 6168802b3c26..8296e1ec9e9d 100644
--- a/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "KartoffelToby";
   domain = "better_thermostat";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "KartoffelToby";
     repo = "better_thermostat";
     tag = version;
-    hash = "sha256-RxrtQidQJ2MeiQSExM+AN9xzITvzpm6lRSrqwfcc5RA=";
+    hash = "sha256-E9kBq1o6c1HyPwR2zijU9hyGME2mjYWaBIGzwBqXvRE=";
   };
 
   dependencies = [

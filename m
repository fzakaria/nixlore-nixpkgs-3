From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/54] home-assistant-custom-components.ecoflow_cloud: 1.7.2 -> 1.8.1
Date: Sat, 19 Dec 2026 22:24:00 +0000
Message-ID: <604828.patch.8a77f7c9b927@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/8a77f7c9b927c2ee80e3ec44f6c0204baa90b305
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222400.wnEkgg5QqvquEnT9VeW4mWC9cjXzXWh0cGJfdHS-sEA@z>

Diff: https://github.com/tolwi/hassio-ecoflow-cloud/compare/v1.7.2...v1.8.1

Changelog: https://github.com/tolwi/hassio-ecoflow-cloud/releases/tag/v1.8.1
---
 .../custom-components/ecoflow_cloud/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
index 5e057c68079e..58d58721a98f 100644
--- a/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "tolwi";
   domain = "ecoflow_cloud";
-  version = "1.7.2";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "tolwi";
     repo = "hassio-ecoflow-cloud";
     tag = "v${version}";
-    hash = "sha256-mr09xZG/IyOdCmFNm0kP7bR6t2LZ6PRcMCvcaleCzcs=";
+    hash = "sha256-fTeY1jdotoUADi+Lzw2o6sGKWy3XFEJDldowi+Gq44E=";
   };
 
   ignoreVersionRequirement = [

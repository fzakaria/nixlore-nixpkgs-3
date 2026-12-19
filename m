From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/50] home-assistant-custom-components.econet300: 1.3.10 -> 1.4.1
Date: Sat, 19 Dec 2026 22:23:59 +0000
Message-ID: <604828.patch.0b8ffabb2909@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/0b8ffabb290959ff157313be831c02bd7b462342
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222359.XDdYtudbW6FrYAdC74cJxTZHvY15QexbvfhUto3c2VM@z>

Diff: https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration/compare/v1.3.10...v1.4.1

Changelog: https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration/releases/tag/v1.4.1
---
 .../home-assistant/custom-components/econet300/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/econet300/package.nix b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
index 5a25ab9f8256..69a13e215356 100644
--- a/pkgs/servers/home-assistant/custom-components/econet300/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
@@ -5,7 +5,7 @@
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
-  version = "1.3.10";
+  version = "1.4.1";
   domain = "econet300";
   owner = "jontofront";
 
@@ -13,7 +13,7 @@ buildHomeAssistantComponent (finalAttrs: {
     owner = "jontofront";
     repo = "ecoNET-300-Home-Assistant-Integration";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YhYLcKc0XJokOQGCD5hJHqYauWqHv2+MCagKTlQC/HY=";
+    hash = "sha256-k1A5sx6ouCulDIWgH0V3+wVl1rjX2gYFLNCerIR/HCQ=";
   };
 
   meta = {

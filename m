From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/55] home-assistant-custom-components.lednetwf_ble: 3.0.1 -> 4.0.0
Date: Sat, 19 Dec 2026 22:24:03 +0000
Message-ID: <604828.patch.17b41e2599a4@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/17b41e2599a423833773f93f3984d785859e406a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222403.7fR5A5hs4WDKwV6GFTXZiwTWJFLSrqN88Anm4atw_IM@z>

Diff: https://github.com/8none1/lednetwf_ble/compare/v3.0.1...v4.0.0

Changelog: https://github.com/8none1/lednetwf_ble/releases/tag/v4.0.0
---
 .../home-assistant/custom-components/lednetwf_ble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix b/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
index 125fc385af98..58a2a476cbb2 100644
--- a/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 let
-  version = "3.0.1";
+  version = "4.0.0";
 in
 buildHomeAssistantComponent {
   owner = "8none1";
@@ -19,7 +19,7 @@ buildHomeAssistantComponent {
     owner = "8none1";
     repo = "lednetwf_ble";
     tag = "v${version}";
-    hash = "sha256-frCpT6LvVG3cPpJe3w/gVVeKTW3kEiaTaA3qQtyv0bA=";
+    hash = "sha256-bNWrkH2O0xUaA9q3ybYT/MTb0ZoT8oNztQS8gF9BjgY=";
   };
 
   dependencies = [

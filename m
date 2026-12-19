From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/50] home-assistant-custom-components.solax_modbus: 2026.11.04 -> 2026.12.01
Date: Sat, 19 Dec 2026 22:24:10 +0000
Message-ID: <604828.patch.41159d0ed4c3@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/41159d0ed4c3f1daee1217ac9b106ef833aa5a8e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222410.kVc8N1Z3OESovFOW-g84ZlGI5QQfOMXSDeUqBFFfujU@z>

Diff: https://github.com/wills106/homeassistant-solax-modbus/compare/2026.11.04...2026.12.01

Changelog: https://github.com/wills106/homeassistant-solax-modbus/releases/tag/2026.12.01
---
 .../home-assistant/custom-components/solax_modbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
index ee04e349d680..290282050742 100644
--- a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "wills106";
   domain = "solax_modbus";
-  version = "2026.11.04";
+  version = "2026.12.01";
 
   src = fetchFromGitHub {
     owner = "wills106";
     repo = "homeassistant-solax-modbus";
     tag = version;
-    hash = "sha256-sHT8h/vOTD/Y730An/3OpfWB8ZghZ/78F528IZodTUI=";
+    hash = "sha256-O0EVX8UFmCHvoiH/HA9WplA08BztSLVKP5MD+NibXJY=";
   };
 
   ignoreVersionRequirement = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.solax_modbus: 2026.12.01 -> 2026.12.02
Date: Sun, 27 Dec 2026 13:54:12 +0000
Message-ID: <608058.patch.6889339ba437@nixpkgs.nixlore.dev>
In-Reply-To: <608058@nixpkgs.nixlore.dev>
References: <608058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608058/commits/6889339ba437b752e81e24920e4ff2f83ad4b70e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/solax_modbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
index 290282050742..bad976358c19 100644
--- a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "wills106";
   domain = "solax_modbus";
-  version = "2026.12.01";
+  version = "2026.12.02";
 
   src = fetchFromGitHub {
     owner = "wills106";
     repo = "homeassistant-solax-modbus";
     tag = version;
-    hash = "sha256-O0EVX8UFmCHvoiH/HA9WplA08BztSLVKP5MD+NibXJY=";
+    hash = "sha256-M0zEA6biarM8+CvkDbNlgnngPOgCFQ/t09tzoDp1Hn0=";
   };
 
   ignoreVersionRequirement = [

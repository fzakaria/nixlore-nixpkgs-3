From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.solax_modbus: 2026.11.04 -> 2026.12.01
Date: Tue, 15 Dec 2026 13:31:21 +0000
Message-ID: <602772.patch.34bc7eb4057f@nixpkgs.nixlore.dev>
In-Reply-To: <602772@nixpkgs.nixlore.dev>
References: <602772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602772/commits/34bc7eb4057f5cabbbfe97d26cc693daba845399
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

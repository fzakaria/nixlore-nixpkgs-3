From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.battery-state-card: 4.4.0 -> 4.5.0
Date: Fri, 01 Jan 2027 01:36:35 +0000
Message-ID: <610018.patch.b9069f61ae93@nixpkgs.nixlore.dev>
In-Reply-To: <610018@nixpkgs.nixlore.dev>
References: <610018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610018/commits/b9069f61ae93bef20d12032d36028f17e4d425bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/battery-state-card/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
index 03cc47a9123c..ddeb3da5681d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "battery-state-card";
-  version = "4.4.0";
+  version = "4.5.0";
 
   src = fetchFromGitHub {
     owner = "maxwroc";
     repo = "battery-state-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KxGrPM3gEBAZ998exM0FU8/P/UDGwsglFqtemu1/iRQ=";
+    hash = "sha256-dgYpiLKLLd/eLJU1WImmYNS/jfEZ0Jv4feT8Bs7dREQ=";
   };
 
-  npmDepsHash = "sha256-kPY1kPI3NjfqLiaLjZo+YdDRJ4APkZEE4c2APMj57Wo=";
+  npmDepsHash = "sha256-LSpP34E9I4gGTxeupk9Jh0OBwH1P6ioXVnQeAKAGS50=";
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;

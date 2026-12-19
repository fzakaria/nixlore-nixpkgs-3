From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.philips-sonicare-ble: 0.39.0 -> 0.47.0
Date: Sat, 19 Dec 2026 07:48:39 +0000
Message-ID: <604562.patch.018ce055f45a@nixpkgs.nixlore.dev>
In-Reply-To: <604562@nixpkgs.nixlore.dev>
References: <604562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604562/commits/018ce055f45a8ea8fb55181502a1d57890b3feb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/philips-sonicare-ble/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
index ce53585029e4..7de8f00f1277 100644
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mtheli";
   domain = "philips_sonicare_ble";
-  version = "0.39.0";
+  version = "0.47.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "philips_sonicare_ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uZ5lyc6R65qRqtw0Biy8gjnfwo0zn8pZ3aqUcDqh758=";
+    hash = "sha256-08nRSDGBvYkCdfmj9QBQxsst2fevHUmY3H5V2PTUm94=";
   };
 
   nativeCheckInputs = [

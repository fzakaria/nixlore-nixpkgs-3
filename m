From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.philips-sonicare-ble: 0.38.2 -> 0.39.0b3
Date: Sat, 19 Dec 2026 07:48:39 +0000
Message-ID: <604562.patch.7681deef6c5f@nixpkgs.nixlore.dev>
In-Reply-To: <604562@nixpkgs.nixlore.dev>
References: <604562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604562/commits/7681deef6c5fb6544d3a89f2758e4e4e5fb1b624
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/philips-sonicare-ble/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
index 77749f26032a..4a4b1b3cb823 100644
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mtheli";
   domain = "philips_sonicare_ble";
-  version = "0.38.2";
+  version = "0.39.0b3";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "philips_sonicare_ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nk78svIonb9/UnpVv4leFsFzS9FP5dHFm8zCpBcqHjc=";
+    hash = "sha256-HAhkH9wR1iem/Sh9jKk0fEXtzR+FNrmFXoTHlVroxM0=";
   };
 
   nativeCheckInputs = [

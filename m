From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/50] home-assistant-custom-components.philips-sonicare-ble: 0.38.2 -> 0.39.0
Date: Sat, 19 Dec 2026 22:24:11 +0000
Message-ID: <604828.patch.588c426cbff6@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/588c426cbff6e4ce000cd50f2bf61491f282c6c0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222411.OeT6LXqB1z_fweBMr5IIFs2Lg9DMGhqYAXprCdYFtXw@z>

Diff: https://github.com/mtheli/philips_sonicare_ble/compare/v0.38.2...v0.39.0

Changelog: https://github.com/mtheli/philips_sonicare_ble/releases/tag/v0.39.0
---
 .../custom-components/philips-sonicare-ble/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
index 77749f26032a..ce53585029e4 100644
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mtheli";
   domain = "philips_sonicare_ble";
-  version = "0.38.2";
+  version = "0.39.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "philips_sonicare_ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nk78svIonb9/UnpVv4leFsFzS9FP5dHFm8zCpBcqHjc=";
+    hash = "sha256-uZ5lyc6R65qRqtw0Biy8gjnfwo0zn8pZ3aqUcDqh758=";
   };
 
   nativeCheckInputs = [

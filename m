From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.philips-sonicare-ble: 0.38.1 -> 0.38.2
Date: Tue, 15 Dec 2026 17:06:03 +0000
Message-ID: <602857.patch.53afaedc349c@nixpkgs.nixlore.dev>
In-Reply-To: <602857@nixpkgs.nixlore.dev>
References: <602857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602857/commits/53afaedc349c6ce65d17ed06da7936c8e7335ebb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtheli/philips_sonicare_ble/compare/v0.38.1...v0.38.2

Changelog: https://github.com/mtheli/philips_sonicare_ble/releases/tag/v0.38.2
---
 .../custom-components/philips-sonicare-ble/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
index da0c0a4569cc..77749f26032a 100644
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mtheli";
   domain = "philips_sonicare_ble";
-  version = "0.38.1";
+  version = "0.38.2";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "philips_sonicare_ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QOx6HqJ7hrSgs0XV1L8f/u+h0Mmxz8IYdqL9BIq81b4=";
+    hash = "sha256-nk78svIonb9/UnpVv4leFsFzS9FP5dHFm8zCpBcqHjc=";
   };
 
   nativeCheckInputs = [

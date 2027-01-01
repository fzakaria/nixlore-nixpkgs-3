From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] home-assistant-custom-components.anker_solix_official: 1.5.1 -> 1.6.0
Date: Fri, 01 Jan 2027 23:12:26 +0000
Message-ID: <610349.patch.f1f800591aff@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/f1f800591aff1939d11edbe9ce4510958a7a1fe1
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/anker_solix_official/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix b/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix
index e46e875a2ad8..34c4b0f0cc53 100644
--- a/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/anker_solix_official/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "anker-charging";
   domain = "anker_solix_official";
-  version = "1.5.1";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "anker-charging";
     repo = "ha-anker-solix-official";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nhrf1BC3zOOQ91n5hwhQKX3dF08Aub28aAUIAsCZcR0=";
+    hash = "sha256-CqgjwWPPFbDFaUkgAd+q0d96lmsSGNbVg9EPkPY+OuY=";
   };
 
   dependencies = [

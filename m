From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flightradar24: 2.8.0 -> 2.9.0
Date: Wed, 16 Dec 2026 20:36:19 +0000
Message-ID: <603400.patch.f817fec3ed4f@nixpkgs.nixlore.dev>
In-Reply-To: <603400@nixpkgs.nixlore.dev>
References: <603400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603400/commits/f817fec3ed4f3774abe2b65a641e5cd9992b45b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/flightradar24/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
index ffc192d54808..9d4f377de010 100644
--- a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "AlexandrErohin";
   domain = "flightradar24";
-  version = "2.8.0";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "AlexandrErohin";
     repo = "home-assistant-flightradar24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EiGlRoqxpRXSLQxqPceRAnmSTRm63I1zeSbM/l5FjCQ=";
+    hash = "sha256-jD1UiAp7cl2a428W184aL+L5DIpjC9OdnBzBzE8BcGc=";
   };
 
   ignoreVersionRequirement = [

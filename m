From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flightradar24: 2.9.0 -> 2.10.0
Date: Mon, 28 Dec 2026 22:51:03 +0000
Message-ID: <608700.patch.219e9d806137@nixpkgs.nixlore.dev>
In-Reply-To: <608700@nixpkgs.nixlore.dev>
References: <608700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608700/commits/219e9d8061378db34b35994315dbefa4e8b9f21e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/flightradar24/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
index 9d4f377de010..cb4385f44d18 100644
--- a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "AlexandrErohin";
   domain = "flightradar24";
-  version = "2.9.0";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "AlexandrErohin";
     repo = "home-assistant-flightradar24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jD1UiAp7cl2a428W184aL+L5DIpjC9OdnBzBzE8BcGc=";
+    hash = "sha256-2Ma0TBl9p3dAwV9oVm/tWgyxRsFgMz33UyRV+uMEYig=";
   };
 
   ignoreVersionRequirement = [

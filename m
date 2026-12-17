From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.closest_intent: 0.3.0 -> 0.4.0
Date: Thu, 17 Dec 2026 23:08:20 +0000
Message-ID: <603991.patch.28d29a32fea4@nixpkgs.nixlore.dev>
In-Reply-To: <603991@nixpkgs.nixlore.dev>
References: <603991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603991/commits/28d29a32fea4c492ad160fa62ac24e1ee0e07622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charludo/hass-closest-intent/compare/v0.3.0...v0.4.0

Changelog: https://github.com/charludo/hass-closest-intent/releases/tag/v0.4.0
---
 .../custom-components/closest_intent/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix b/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
index 276beac879be..49c99188d6f3 100644
--- a/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "charludo";
   domain = "closest_intent";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "hass-closest-intent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dgq/e+/a8dZNPV8OTOblNYwb3gqkrpUvZ2bC18/RzpI=";
+    hash = "sha256-gWLMOUSQfGde7Q/vaWPbs3pWbjIRmco/oJuCnJ5QtvA=";
   };
 
   dependencies = [

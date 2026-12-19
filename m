From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/50] home-assistant-custom-components.local_openai: 1.17.0 -> 1.18.0
Date: Sat, 19 Dec 2026 22:24:05 +0000
Message-ID: <604828.patch.46555f2403f9@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/46555f2403f9a5115675fbd22b34b53403e4672b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222405.yRXK0vjfr1SevrhzAY0vX76bhVjgYDeKmQ03nLb-t7o@z>

Diff: https://github.com/skye-harris/hass_local_openai_llm/compare/1.17.0...1.18.0

Changelog: https://github.com/skye-harris/hass_local_openai_llm/releases/tag/1.18.0
---
 .../home-assistant/custom-components/local_openai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
index 14ccbe07213a..ddc106ac0a71 100644
--- a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "local_openai";
-  version = "1.17.0";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "hass_local_openai_llm";
     tag = finalAttrs.version;
-    hash = "sha256-TEQb+P0A8m3Q7Mw7sL5nIQ6VBaGfZ9T37NQiLwFKPsQ=";
+    hash = "sha256-qIMw5QOVcjn9nNOHOtuKJWSD+UKbWQrOslkyRQFQO6M=";
   };
 
   dependencies = [

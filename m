From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.local_openai: 1.17.0 -> 1.18.0
Date: Sun, 20 Dec 2026 02:38:18 +0000
Message-ID: <604913.patch.e2420f51f929@nixpkgs.nixlore.dev>
In-Reply-To: <604913@nixpkgs.nixlore.dev>
References: <604913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604913/commits/e2420f51f9298f573e587648e81269faf1038ac6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

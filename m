From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.llm_intents: 1.13.0 -> 1.14.0
Date: Sat, 19 Dec 2026 14:49:26 +0000
Message-ID: <604687.patch.9ee1e9b6f8b8@nixpkgs.nixlore.dev>
In-Reply-To: <604687@nixpkgs.nixlore.dev>
References: <604687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604687/commits/9ee1e9b6f8b84b737b305bd924ff521ab49306c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/llm_intents/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
index 3564692cbf38..61b8e679ccf9 100644
--- a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "llm_intents";
-  version = "1.13.0";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "llm_intents";
     tag = finalAttrs.version;
-    hash = "sha256-aY292BcnqySV/nzwLBq66Rkksfk/Ooh7LNtlvi7gARs=";
+    hash = "sha256-1X1U7qrHmG0ueIgzqhtFUhkS6vfnYqRSih4vZgfBJ88=";
   };
 
   dependencies = [

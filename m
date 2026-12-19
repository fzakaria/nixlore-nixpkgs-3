From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/50] home-assistant-custom-components.llm_intents: 1.13.0 -> 1.14.0
Date: Sat, 19 Dec 2026 22:24:04 +0000
Message-ID: <604828.patch.f431a3da340d@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/f431a3da340d06888b036c366aa046a0da6eb4b8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222404.c6-j4sNfloQdbH9TAwBZXCSPXRpOc8Of-UIeukjaBKE@z>

Diff: https://github.com/skye-harris/llm_intents/compare/1.13.0...1.14.0

Changelog: https://github.com/skye-harris/llm_intents/releases/tag/1.14.0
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

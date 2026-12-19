From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/50] home-assistant-custom-components.illuminance: 5.8.1 -> 5.9.1
Date: Sat, 19 Dec 2026 22:24:02 +0000
Message-ID: <604828.patch.39a65203a700@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/39a65203a7000a86cdef4a020fd320aff4085bfb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222402.72GhLvotsF4225vcJzAt4Suuj27qwseCSd3C5wi0mFQ@z>

Diff: https://github.com/pnbruckner/ha-illuminance/compare/5.8.1...5.9.1

Changelog: https://github.com/pnbruckner/ha-illuminance/releases/tag/5.9.1
---
 .../home-assistant/custom-components/illuminance/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/illuminance/package.nix b/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
index 28c43ecf572d..5850f0dc4094 100644
--- a/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "pnbruckner";
   domain = "illuminance";
-  version = "5.8.1";
+  version = "5.9.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-illuminance";
     tag = version;
-    hash = "sha256-3wXoz9yzdhWJo5Un5SdUdk/hYssvaqdGAAuW6+QGbZk=";
+    hash = "sha256-xYHQShpLO5a5cmMzfY0qaJF9NTLhuMMPCnCvMV9rZ3I=";
   };
 
   meta = {

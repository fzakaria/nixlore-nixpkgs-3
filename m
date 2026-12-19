From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/55] home-assistant-custom-components.blueprints-updater: 2.19.0 -> 2.20.0
Date: Sat, 19 Dec 2026 22:24:07 +0000
Message-ID: <604828.patch.444b6504224f@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/444b6504224f85b6045c334be6739d69e4dc4fb1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222407.TERdfi5FBn2ojP-A6RDGnh6B9LCSeB-R3BUe2GOxbc0@z>

Diff: https://github.com/luuquangvu/blueprints-updater/compare/2.19.0...2.20.0

Changelog: https://github.com/luuquangvu/blueprints-updater/releases/tag/2.20.0
---
 .../custom-components/blueprints-updater/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
index 8a1a9b3dc17e..ccabd2be0b27 100644
--- a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent rec {
   owner = "luuquangvu";
   domain = "blueprints_updater";
-  version = "2.19.0";
+  version = "2.20.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "blueprints-updater";
     tag = version;
-    hash = "sha256-fx5P4eH/OrsTBH4mJ/sYVUNTPtR9GcI4q8X9TxyyEn8=";
+    hash = "sha256-uKLcFU969xrH9YRz/850RJ9bZ0Y5b4t6IrHOUZ31DFU=";
   };
 
   patches = [

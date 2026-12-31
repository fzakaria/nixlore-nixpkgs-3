From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.entity-notes: 4.0.0 -> 4.1.0
Date: Thu, 31 Dec 2026 21:02:06 +0000
Message-ID: <609957.patch.2d6f93849139@nixpkgs.nixlore.dev>
In-Reply-To: <609957@nixpkgs.nixlore.dev>
References: <609957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609957/commits/2d6f93849139caf2d3cf1f77b456f3fbe261b13f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/entity-notes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
index 1d7e379990c3..113d4cf9b2af 100644
--- a/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "martindell";
   domain = "entity_notes";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-entity-notes";
     tag = "v${version}";
-    hash = "sha256-ZOusza2WLUtLKAnx3uKxBfF1ykZ3CIQ9ujr+nCQ+J2k=";
+    hash = "sha256-8P2nRvHdsDiCks5PWfhfRFvJ0YNi+OJVnGDW66o7uTQ=";
   };
 
   dependencies = [

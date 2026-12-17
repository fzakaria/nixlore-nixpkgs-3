From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.entity-notes: 3.8.0 -> 4.0.0
Date: Thu, 17 Dec 2026 23:43:50 +0000
Message-ID: <604001.patch.b87ea0d34c30@nixpkgs.nixlore.dev>
In-Reply-To: <604001@nixpkgs.nixlore.dev>
References: <604001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604001/commits/b87ea0d34c309cb41834b335a15159ce0c822b07
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martindell/ha-entity-notes/compare/v3.8.0...v4.0.0

Changelog: https://github.com/martindell/ha-entity-notes/releases/tag/v4.0.0
---
 .../home-assistant/custom-components/entity-notes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
index cca657af1999..1d7e379990c3 100644
--- a/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "martindell";
   domain = "entity_notes";
-  version = "3.8.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-entity-notes";
     tag = "v${version}";
-    hash = "sha256-8KHX9oHkH2lWdd2a926UHJPx8OwKnfMh03QR/G9bRlc=";
+    hash = "sha256-ZOusza2WLUtLKAnx3uKxBfF1ykZ3CIQ9ujr+nCQ+J2k=";
   };
 
   dependencies = [

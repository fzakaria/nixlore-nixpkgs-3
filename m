From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.entity-notes: 3.6.0 -> 3.8.0
Date: Tue, 15 Dec 2026 17:07:27 +0000
Message-ID: <602859.patch.5279bb9fff80@nixpkgs.nixlore.dev>
In-Reply-To: <602859@nixpkgs.nixlore.dev>
References: <602859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602859/commits/5279bb9fff8092cf8c6438f2f61d97b59433600f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martindell/ha-entity-notes/compare/v3.6.0...v3.8.0

Changelog: https://github.com/martindell/ha-entity-notes/releases/tag/v3.8.0
---
 .../home-assistant/custom-components/entity-notes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
index 0b4796750b95..cca657af1999 100644
--- a/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "martindell";
   domain = "entity_notes";
-  version = "3.6.0";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-entity-notes";
     tag = "v${version}";
-    hash = "sha256-HF75VN2yer+YUyTLSrlxPGTsvV9ty50eDMwJjNihLk0=";
+    hash = "sha256-8KHX9oHkH2lWdd2a926UHJPx8OwKnfMh03QR/G9bRlc=";
   };
 
   dependencies = [

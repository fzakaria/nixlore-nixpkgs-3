From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/50] home-assistant-custom-components.adaptive_lighting: 1.34.1 -> 1.35.1
Date: Sat, 19 Dec 2026 22:23:54 +0000
Message-ID: <604828.patch.b25e8f3b6d23@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/b25e8f3b6d2378d7150757373ac61a60a3c77cf7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222354.zpXrlY9Y9Nru_3EsLu25Td9pwdr0wLFkBrIc8O-pVFw@z>

Diff: https://github.com/basnijholt/adaptive-lighting/compare/v1.34.1...v1.35.1

Changelog: https://github.com/basnijholt/adaptive-lighting/releases/tag/v1.35.1
---
 .../custom-components/adaptive_lighting/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
index aa1e069491eb..ff24ca68e25c 100644
--- a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "basnijholt";
   domain = "adaptive_lighting";
-  version = "1.34.1";
+  version = "1.35.1";
 
   src = fetchFromGitHub {
     owner = "basnijholt";
     repo = "adaptive-lighting";
     tag = "v${version}";
-    hash = "sha256-nQI6LDPK8BWzm+3Id6SPdfWhIniSgSTZBj2oHGgpVq0=";
+    hash = "sha256-OF/Cb9Z1ehReZToZDOyNdz4lBAEHhDNkJKWCh1WFoGk=";
   };
 
   meta = {

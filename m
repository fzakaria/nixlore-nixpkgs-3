From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.homematicip_local: 2.14.0 -> 2.15.0
Date: Wed, 30 Dec 2026 19:46:29 +0000
Message-ID: <609552.patch.455839bea190@nixpkgs.nixlore.dev>
In-Reply-To: <609552@nixpkgs.nixlore.dev>
References: <609552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609552/commits/455839bea190e41449af1415bad93b2e147be79f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/custom_homematic/compare/2.14.0...2.15.0

Changelog: https://github.com/SukramJ/custom_homematic/blob/2.15.0/changelog.md
---
 .../custom-components/homematicip_local/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index 409a516229ac..8d13274754f5 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -17,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "2.14.0";
+  version = "2.15.0";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "custom_homematic";
     tag = version;
-    hash = "sha256-SxOfvyFfGpd4919YLEGurcjriwEl+ZtcvtPfHBo3+rs=";
+    hash = "sha256-CYaee+FOZSQPmik3hcVqZvLCndowMSaositNbKuAhPc=";
   };
 
   postPatch = ''

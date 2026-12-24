From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] home-assistant-custom-components.homematicip_local: 2.13.0 -> 2.14.0
Date: Thu, 24 Dec 2026 23:04:08 +0000
Message-ID: <607080.patch.cbd282c69b13@nixpkgs.nixlore.dev>
In-Reply-To: <607080@nixpkgs.nixlore.dev>
References: <607080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607080/commits/cbd282c69b1309ca34450e273af74c678e8517c7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/custom_homematic/compare/2.13.0...2.14.0

Changelog: https://github.com/SukramJ/custom_homematic/blob/2.14.0/changelog.md
---
 .../custom-components/homematicip_local/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index 0928257138e0..514788cf6911 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -17,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "2.13.0";
+  version = "2.14.0";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "custom_homematic";
     tag = version;
-    hash = "sha256-hjPuNV/LkNj+8uthBLPkR+q/l4ubKHhInX73sM94CZo=";
+    hash = "sha256-SxOfvyFfGpd4919YLEGurcjriwEl+ZtcvtPfHBo3+rs=";
   };
 
   postPatch = ''

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] home-assistant-custom-components.homematicip_local: 2.15.0 -> 2.16.0
Date: Sat, 02 Jan 2027 05:24:05 +0000
Message-ID: <610441.patch.163aca0fa9dd@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/163aca0fa9ddf5f9a60e196aa1f58746a0cf8e8d
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/custom_homematic/compare/2.15.0...2.16.0

Changelog: https://github.com/SukramJ/custom_homematic/blob/2.16.0/changelog.md
---
 .../custom-components/homematicip_local/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index 8d13274754f5..8d6b0d821f73 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -17,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "2.15.0";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "custom_homematic";
     tag = version;
-    hash = "sha256-CYaee+FOZSQPmik3hcVqZvLCndowMSaositNbKuAhPc=";
+    hash = "sha256-yWyH2RCd4jrLy1PM0fZXhca3iP92bVDE5kFENjO9B7Y=";
   };
 
   postPatch = ''

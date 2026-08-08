From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/45] nerva: 1.94.16 -> 1.94.23
Date: Sat, 08 Aug 2026 19:58:43 +0000
Message-ID: <550583.patch.9347123c18a7@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/9347123c18a7d6469e3b8ad65976e3d3949812f8
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.94.16...v1.94.23

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.94.23/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 84adb0ebc31c..109475a6df07 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.94.16";
+  version = "1.94.23";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hRsfPsOrXlBRWYS5kwvMS0thoo8RlFWOfJYYmSX66zo=";
+    hash = "sha256-ONu0iXbLHdXuOX9tdIBMTwVBb6GGlSAYsSBJhmAiD0E=";
   };
 
   vendorHash = "sha256-kViiNlP3IaHyTQ/WqlV+CfJ7fdyhl1YtPONZYFOVcMw=";

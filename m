From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] nerva: 1.94.31 -> 1.94.36
Date: Thu, 24 Dec 2026 09:07:37 +0000
Message-ID: <606823.patch.625de98d423c@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/625de98d423c756673bae46c09c0641b021e74d6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.94.31...v1.94.36

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.94.36/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 58b773622c81..6049d00769e1 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.94.31";
+  version = "1.94.36";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nsvo6pAlKPqpHG0qVDpwhtJHlOI3dHSjehS8S/6NNo0=";
+    hash = "sha256-UvBzKmTxUc5uN+4pRoTNs72MyBG97MDrWyYAWUAtKgY=";
   };
 
   vendorHash = "sha256-kViiNlP3IaHyTQ/WqlV+CfJ7fdyhl1YtPONZYFOVcMw=";

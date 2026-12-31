From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.94.23 -> 1.94.31
Date: Thu, 31 Dec 2026 16:05:20 +0000
Message-ID: <609881.patch.f386ce5b107f@nixpkgs.nixlore.dev>
In-Reply-To: <609881@nixpkgs.nixlore.dev>
References: <609881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609881/commits/f386ce5b107fe1383c8536fb2d81233faa2cd89a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.94.23...v1.94.31

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.94.31/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 109475a6df07..58b773622c81 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.94.23";
+  version = "1.94.31";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ONu0iXbLHdXuOX9tdIBMTwVBb6GGlSAYsSBJhmAiD0E=";
+    hash = "sha256-Nsvo6pAlKPqpHG0qVDpwhtJHlOI3dHSjehS8S/6NNo0=";
   };
 
   vendorHash = "sha256-kViiNlP3IaHyTQ/WqlV+CfJ7fdyhl1YtPONZYFOVcMw=";

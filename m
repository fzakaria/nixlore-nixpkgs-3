From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.94.8 -> 1.94.16
Date: Tue, 29 Dec 2026 23:26:55 +0000
Message-ID: <609199.patch.99cfb0024d90@nixpkgs.nixlore.dev>
In-Reply-To: <609199@nixpkgs.nixlore.dev>
References: <609199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609199/commits/99cfb0024d9021aa647f45d50fd3da3fc136bcaa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.94.8...v1.94.16

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.94.16/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index eabaf455f2f1..84adb0ebc31c 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,16 +6,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.94.8";
+  version = "1.94.16";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/gmlWlK8/4BXQlo0Ya537BwE2oX3CdUcJW6ojI3TS6Y=";
+    hash = "sha256-hRsfPsOrXlBRWYS5kwvMS0thoo8RlFWOfJYYmSX66zo=";
   };
 
-  vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";
+  vendorHash = "sha256-kViiNlP3IaHyTQ/WqlV+CfJ7fdyhl1YtPONZYFOVcMw=";
 
   ldflags = [
     "-s"

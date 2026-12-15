From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.94.1 -> 1.94.2
Date: Tue, 15 Dec 2026 10:12:21 +0000
Message-ID: <602715.patch.8a27b0c5779c@nixpkgs.nixlore.dev>
In-Reply-To: <602715@nixpkgs.nixlore.dev>
References: <602715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602715/commits/8a27b0c5779c41b43474304817fbb5fd2f2ddc28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.94.1...v1.94.2

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.94.2/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 92b834d971ff..ddcb3ba782ad 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.94.1";
+  version = "1.94.2";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b2EjeiTTtAm9G285/LBeeHT6jEmU0UrdrWPeTuVxreA=";
+    hash = "sha256-RMIHM5wBIfjaddufVC3oizjRvrDH+2uvineRKwzZJ0w=";
   };
 
   vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";

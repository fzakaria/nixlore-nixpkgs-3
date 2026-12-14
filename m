From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.94.0 -> 1.94.1
Date: Mon, 14 Dec 2026 09:25:28 +0000
Message-ID: <602248.patch.2703b2231b4d@nixpkgs.nixlore.dev>
In-Reply-To: <602248@nixpkgs.nixlore.dev>
References: <602248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602248/commits/2703b2231b4de382968b434f6ed4de3830597975
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.94.0...v1.94.1

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.94.1/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index f66f049b8741..92b834d971ff 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.94.0";
+  version = "1.94.1";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TkfahxwYsPkDo7akTPeg5n8fMG0LC91tgSIwR18+S2k=";
+    hash = "sha256-b2EjeiTTtAm9G285/LBeeHT6jEmU0UrdrWPeTuVxreA=";
   };
 
   vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";

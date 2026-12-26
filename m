From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/57] img4tool: 229 -> 230
Date: Sat, 26 Dec 2026 21:41:59 +0000
Message-ID: <607782.patch.8a6c7adb5afd@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/8a6c7adb5afd9b36c6a4e9efc00bbedff13bd285
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbeec5eb14ec6871fccdbb979819909886dfbf09)
---
 pkgs/by-name/im/img4tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/img4tool/package.nix b/pkgs/by-name/im/img4tool/package.nix
index 87af85a7ffa9..0990de794a52 100644
--- a/pkgs/by-name/im/img4tool/package.nix
+++ b/pkgs/by-name/im/img4tool/package.nix
@@ -12,13 +12,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "img4tool";
-  version = "229";
+  version = "230";
 
   src = fetchFromGitHub {
     owner = "tihmstar";
     repo = "img4tool";
     tag = finalAttrs.version;
-    hash = "sha256-iF8ZyGG7cZ5mq/nh250NeG7rxBBR7CXnufPgGg6EsGA=";
+    hash = "sha256-9ceoENlJi/ozjVVDLcP4yd0ozcbp0MnDpAzXR02h+K0=";
   };
 
   # Do not depend on git to calculate version, instead

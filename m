From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] portmod: 2.9.2 -> 2.9.3
Date: Tue, 29 Dec 2026 13:51:50 +0000
Message-ID: <608937.patch.c96e6748703b@nixpkgs.nixlore.dev>
In-Reply-To: <608937@nixpkgs.nixlore.dev>
References: <608937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608937/commits/c96e6748703b47f6eb1b3c0c566d1b8002b18279
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/portmod/portmod/-/compare/v2.9.2...v2.9.3

Changelog: https://gitlab.com/portmod/portmod/-/blob/v2.9.3/CHANGELOG.md
---
 pkgs/by-name/po/portmod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 997ceff752a6..ba33e49553aa 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -17,13 +17,13 @@
 }:
 
 let
-  version = "2.9.2";
+  version = "2.9.3";
 
   src = fetchFromGitLab {
     owner = "portmod";
     repo = "Portmod";
     tag = "v${version}";
-    hash = "sha256-/cO+NrGJwHj0S6Ubo8uXaIx/Qw+6V71mhLPLYIcscZI=";
+    hash = "sha256-H5Y+oSGiPFLOUORVsI6xW7P4REA6oGYKNqxBp5BLgGQ=";
   };
 
   portmod-rust = rustPlatform.buildRustPackage {

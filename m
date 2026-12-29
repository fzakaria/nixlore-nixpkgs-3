From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] paseo: 0.20.3 -> 0.21.1
Date: Tue, 29 Dec 2026 02:43:33 +0000
Message-ID: <608784.patch.4536a5635dd0@nixpkgs.nixlore.dev>
In-Reply-To: <608784@nixpkgs.nixlore.dev>
References: <608784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608784/commits/4536a5635dd08cc3e0a2e3b0b72112c634132997
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.20.3...v0.21.1

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.21.1/CHANGELOG.md

(cherry picked from commit 9dc2ddccac233c74e0ade75fe44aed45364e8e44)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 2d3d304089f9..2a46bf4ef402 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.20.3";
+  version = "0.21.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4DkUx2/CtXIFj1meyvE6OOHlTHArQSOBmSFc9LkL4Lo=";
+    hash = "sha256-Cm/ZcsHvMEnJLBOz0CMY3e4I87odjjBEFo8KctQZBqM=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-VYcDowURgEphAw+/eUW5dZvo+rWb8oR+cCdSLa4dPgQ=";
+  npmDepsHash = "sha256-0WZjMAqJFtpfnIPSFVC7DUAZNgBCVFOJZv2NZoF3PLE=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 

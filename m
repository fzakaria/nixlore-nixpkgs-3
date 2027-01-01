From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] paseo: 0.21.5 -> 0.21.6
Date: Fri, 01 Jan 2027 09:52:33 +0000
Message-ID: <610097.patch.ce0c30bde591@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/ce0c30bde59162a205b103aa77b5eb60fe47a787
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.21.5...v0.21.6

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.21.6/CHANGELOG.md

(cherry picked from commit 5ef7b67d6089cedb16c3091687125d03611796d6)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 19011317561b..8e11ec024f28 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.21.5";
+  version = "0.21.6";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O6hag4+NOuojLfLJRrsfEHB1w5drHLS7buCqeFNIKS0=";
+    hash = "sha256-qdtioybKiKponpY65lAaKs6K0EWRq4Y4P7ghGkde2gs=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-snh+Jb/hkyJs1s4T/QYcYvR8HoQQl9UGq/97jbAzpNQ=";
+  npmDepsHash = "sha256-oC69SQcVUTAmiPsHOVv27rsqZCsibqqpFUBXT4JUvnk=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 

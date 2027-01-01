From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] paseo: 0.21.6 -> 0.22.0
Date: Fri, 01 Jan 2027 09:52:34 +0000
Message-ID: <610097.patch.a9558cf70b92@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/a9558cf70b92ad4e50d2ff87d3ad9a0b55b09ddb
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 381168eecae37a65e1e1e6f0c68549b1e404ef22)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 8e11ec024f28..71c66925258c 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.21.6";
+  version = "0.22.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qdtioybKiKponpY65lAaKs6K0EWRq4Y4P7ghGkde2gs=";
+    hash = "sha256-CB+gBpF3A3IsqBpYuJmY0xVEDJYF9CVdcpsmiJ50UG4=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-oC69SQcVUTAmiPsHOVv27rsqZCsibqqpFUBXT4JUvnk=";
+  npmDepsHash = "sha256-lL5E99eLe3YtGZCmb5MzCdgOK3iz0uJ08JLfFq+EpyQ=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 

From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: 4.1.18 -> 4.1.19
Date: Thu, 17 Dec 2026 20:31:59 +0000
Message-ID: <603915.patch.97335c54e280@nixpkgs.nixlore.dev>
In-Reply-To: <603915@nixpkgs.nixlore.dev>
References: <603915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603915/commits/97335c54e280d4bd5bb933881e077a9a90b68231
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/node-red/node-red/releases/tag/4.1.19
---
 pkgs/by-name/no/node-red/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index 234e11bcd84c..ebe3f6c6d0f0 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "node-red";
-  version = "4.1.18";
+  version = "4.1.19";
 
   src = fetchFromGitHub {
     owner = "node-red";
     repo = "node-red";
     tag = version;
-    hash = "sha256-x1wiP0kXtys24Iaduv8PcDdoGeyHbiWP+d3YMGeg9Pk=";
+    hash = "sha256-Bsfa6xncQK0oT2AUsikiz/IwS7slREHIQl1P5sSSZkA=";
   };
 
-  npmDepsHash = "sha256-NcyH/zU6Qkd6senonpoUf6Gd7vDMDrAxg+gZs5PIarU=";
+  npmDepsHash = "sha256-14W6onyIlCkyKFhRHRUCtxnvJQYQHfo4fb13JTqKjp8=";
 
   postPatch =
     let

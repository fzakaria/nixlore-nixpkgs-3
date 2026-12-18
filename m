From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: 4.1.19 -> 4.1.20
Date: Fri, 18 Dec 2026 18:25:34 +0000
Message-ID: <604341.patch.5b2b46fba6d0@nixpkgs.nixlore.dev>
In-Reply-To: <604341@nixpkgs.nixlore.dev>
References: <604341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604341/commits/5b2b46fba6d0f16fa7c292356e0612eaf5464b10
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/node-red/node-red/releases/tag/4.1.20
---
 pkgs/by-name/no/node-red/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index ebe3f6c6d0f0..d6054b0a33f8 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -9,13 +9,13 @@
 
 buildNpmPackage rec {
   pname = "node-red";
-  version = "4.1.19";
+  version = "4.1.20";
 
   src = fetchFromGitHub {
     owner = "node-red";
     repo = "node-red";
     tag = version;
-    hash = "sha256-Bsfa6xncQK0oT2AUsikiz/IwS7slREHIQl1P5sSSZkA=";
+    hash = "sha256-xYEIkwflQgenGHLNLDnL5fcPNCt9qDxvW80US8fwcQQ=";
   };
 
   npmDepsHash = "sha256-14W6onyIlCkyKFhRHRUCtxnvJQYQHfo4fb13JTqKjp8=";

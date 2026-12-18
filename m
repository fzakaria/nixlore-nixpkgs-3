From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netbird-dashboard: 2.102.1 -> 2.103.0
Date: Fri, 18 Dec 2026 09:24:09 +0000
Message-ID: <604122.patch.6ea2b71acef4@nixpkgs.nixlore.dev>
In-Reply-To: <604122@nixpkgs.nixlore.dev>
References: <604122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604122/commits/6ea2b71acef4a794899cb73da72582ae5a0e7f41
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/netbirdio/dashboard/compare/v2.102.1...v2.103.0
---
 pkgs/by-name/ne/netbird-dashboard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbird-dashboard/package.nix b/pkgs/by-name/ne/netbird-dashboard/package.nix
index 513271abcf18..aea40390368a 100644
--- a/pkgs/by-name/ne/netbird-dashboard/package.nix
+++ b/pkgs/by-name/ne/netbird-dashboard/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "netbird-dashboard";
-  version = "2.102.1";
+  version = "2.103.0";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "dashboard";
     rev = "v${version}";
-    hash = "sha256-fh4ePBydV0yAwLlasSbEjUwcxylFJndZfZLYGlG7nxM=";
+    hash = "sha256-0Dblqtl+b2UHqpBN35i1hlG5YdTk0XEBNupPwJM25pU=";
   };
 
-  npmDepsHash = "sha256-SO5T7cPNx+k+gSVSMIRCIsEYJH0N5be5pWe6Anc6S8w=";
+  npmDepsHash = "sha256-Ug+WBL8kJPwovcx9yKwu3f1m6239Vp7wVHbzY3Gg1Fw=";
 
   installPhase = ''
     cp -R out $out

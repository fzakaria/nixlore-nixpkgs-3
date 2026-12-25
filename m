From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniflux: 2.3.6 -> 2.3.7
Date: Fri, 25 Dec 2026 20:55:14 +0000
Message-ID: <607389.patch.2597cffbfea0@nixpkgs.nixlore.dev>
In-Reply-To: <607389@nixpkgs.nixlore.dev>
References: <607389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607389/commits/2597cffbfea011bf2928e61da6d35b63ca1bd265
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/miniflux/v2/compare/2.3.6...2.3.7

Changelog: https://miniflux.app/releases/2.3.7.html
(cherry picked from commit a3e9dd0a28879407c06a203befb2abad24943b24)
---
 pkgs/by-name/mi/miniflux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
index 1de1340ec2ed..fe0576cebd55 100644
--- a/pkgs/by-name/mi/miniflux/package.nix
+++ b/pkgs/by-name/mi/miniflux/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "miniflux";
-  version = "2.3.6";
+  version = "2.3.7";
 
   src = fetchFromGitHub {
     owner = "miniflux";
     repo = "v2";
     tag = finalAttrs.version;
-    hash = "sha256-bNy2ARqMTWJBjbEm/8ioJ0EQHPN8UKbWChP3VU/ETO0=";
+    hash = "sha256-7ef7AH203X4I8xB0pT20PXU0uxKYvc9BNshK8zwZDxQ=";
   };
 
-  vendorHash = "sha256-LaDqhRy/f9psuOXSLvl0kFOAiaBsIMBoNZsNUKDvYBw=";
+  vendorHash = "sha256-iTgz/5qrfiXUuJ45iRAEnD/Cnii5D+1uGT4fJqham4w=";
 
   nativeBuildInputs = [ installShellFiles ];
 

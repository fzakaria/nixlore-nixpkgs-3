From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] cnspec: 14.24.0 -> 14.25.0
Date: Sat, 02 Jan 2027 14:10:56 +0000
Message-ID: <610635.patch.9c5e714902f5@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/9c5e714902f58549b8ba6ee4a8274b7677caf81a
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mondoohq/cnspec/compare/v14.24.0...v14.25.0

Changelog: https://github.com/mondoohq/cnspec/releases/tag/v14.25.0
---
 pkgs/by-name/cn/cnspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
index 05c7564b64f2..74cc0209eea8 100644
--- a/pkgs/by-name/cn/cnspec/package.nix
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -9,18 +9,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cnspec";
-  version = "14.24.0";
+  version = "14.25.0";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TcCau4H2oRafxuEsOmVOwt6pFUCsguipp6LWa45xfLs=";
+    hash = "sha256-zYGiZIp++Ymwe6Pq3PAzqVJO8rRxt6riS/jl9Psp4s0=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-Bpv9VrK3gDqDJfbD2Bvc+0bFQLlImM7hVbkRLPIfb/8=";
+  vendorHash = "sha256-a5ur8nx4JuGYInAf5CHVXZlFi4SHNQSwbM5eOdzAutY=";
 
   subPackages = [ "apps/cnspec" ];
 

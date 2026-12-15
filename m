From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nezha: 2.8.4 -> 2.12.1
Date: Tue, 15 Dec 2026 10:28:34 +0000
Message-ID: <602718.patch.05de8ca4cf77@nixpkgs.nixlore.dev>
In-Reply-To: <602718@nixpkgs.nixlore.dev>
References: <602718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602718/commits/05de8ca4cf77c2dacddf40c3ec2a4bf1131ca73f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c6d3084f3fbc4cc764247d8ed926c60e39d0e2e)
---
 pkgs/by-name/ne/nezha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index c323af319f02..be30119385a8 100644
--- a/pkgs/by-name/ne/nezha/package.nix
+++ b/pkgs/by-name/ne/nezha/package.nix
@@ -49,13 +49,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "nezha";
-  version = "2.8.4";
+  version = "2.12.1";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "nezha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DoUjJug+gNZpDSmectMVp0xwkLcs9UcdWqXpQgpcvFE=";
+    hash = "sha256-nSIdEF+1LJ7qJ8zyR1OeHX1rVkzlb0YiKhRSnr0UAAA=";
   };
 
   proxyVendor = true;

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.94.3 -> 1.94.7
Date: Wed, 23 Dec 2026 20:16:38 +0000
Message-ID: <606608.patch.a8b3aa562570@nixpkgs.nixlore.dev>
In-Reply-To: <606608@nixpkgs.nixlore.dev>
References: <606608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606608/commits/a8b3aa562570cd4490b08d56b2c963ea0fa9c32e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.94.3...v1.94.7

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.94.7/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 1d940fca4093..171d22f52edc 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.94.3";
+  version = "1.94.7";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WX1S8sN5H0wkHHGEv3kCF6i/ek521IOciT+/iTOy6PY=";
+    hash = "sha256-Ntxq+MefRn1IVCIKDDVF6K0sDnU3EaSKsT/B8xAVbs0=";
   };
 
   vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";

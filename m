From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webdav: 6.0.0 -> 6.0.2
Date: Thu, 31 Dec 2026 15:25:25 +0000
Message-ID: <609867.patch.df4d31c2ab22@nixpkgs.nixlore.dev>
In-Reply-To: <609867@nixpkgs.nixlore.dev>
References: <609867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609867/commits/df4d31c2ab22ce6b15633135850dd5ffe1d77e58
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231152525.IJ0t5kHFKFVwQUIQa3X9ivy-tKYgy9165BxkdlWamu0@z>

Diff: https://github.com/hacdias/webdav/compare/v6.0.0...v6.0.2

Changelog: https://github.com/hacdias/webdav/releases/tag/v6.0.2
---
 pkgs/by-name/we/webdav/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
index b9d4265067fb..bc02960f5fa4 100644
--- a/pkgs/by-name/we/webdav/package.nix
+++ b/pkgs/by-name/we/webdav/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "webdav";
-  version = "6.0.0";
+  version = "6.0.2";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uB2pTOTNKA1T+wmZCOtVOl+rSlTeeE+FK/rM2r1/BXQ=";
+    hash = "sha256-qR3H2LF9Y23bGXALcBj9J/elP+4HcMvVyjYIS8bQPdQ=";
   };
 
-  vendorHash = "sha256-CBNyrCmE1gGzG+z9HvkLl9vbpQm85IO6hbA1BjHIKxg=";
+  vendorHash = "sha256-ZWJFuTZSBvg5rHp2K/GyDU7vTuw1cCyJpsVs+VAnseY=";
 
   __darwinAllowLocalNetworking = true;
 

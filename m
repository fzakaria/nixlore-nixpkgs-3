From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfspeedtest: 2.3.0 -> 2.3.2
Date: Sat, 12 Dec 2026 20:50:23 +0000
Message-ID: <601534.patch.c61c44a006e1@nixpkgs.nixlore.dev>
In-Reply-To: <601534@nixpkgs.nixlore.dev>
References: <601534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601534/commits/c61c44a006e13de5407f70a6457ba966d48a69e5
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212205023.xgwEFQ6G4cAXv3vln5habmQl_HPCLalENsgEwJpDeEU@z>

Diff: https://github.com/code-inflation/cfspeedtest/compare/v2.3.0...v2.3.2

Changelog: https://github.com/code-inflation/cfspeedtest/releases/tag/v2.3.2
---
 pkgs/by-name/cf/cfspeedtest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cfspeedtest/package.nix b/pkgs/by-name/cf/cfspeedtest/package.nix
index 648d348c28bd..c51b2a445554 100644
--- a/pkgs/by-name/cf/cfspeedtest/package.nix
+++ b/pkgs/by-name/cf/cfspeedtest/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cfspeedtest";
-  version = "2.3.0";
+  version = "2.3.2";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "code-inflation";
     repo = "cfspeedtest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ut3o5vSd4kiEQ2ymFEHj3SNmHKJTpbm0Dzh9XFCeOP8=";
+    hash = "sha256-/D1HP2sfgysmnHv+15x4nLg5UZ+fgOn0YHDuOULHyJ8=";
   };
 
-  cargoHash = "sha256-Rxp0JS6Y8XqSp0dQBzK8KOgIwQm0+TbofInnU2uzpVk=";
+  cargoHash = "sha256-195Blo6MM6HqA/aY5v6I9uOB+Ot6Q1iX4SJuBs5lbK0=";
 
   buildInputs = [ aws-lc ];
 

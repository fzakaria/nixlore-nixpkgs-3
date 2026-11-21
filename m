From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] sqruff: 0.44.0 -> 0.45.0
Date: Sat, 21 Nov 2026 12:32:25 +0000
Message-ID: <591265.patch.8ac26b5eb23f@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/8ac26b5eb23fccdef2e43ed37f312063cfb36437
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqruff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
index a7c2e57a117e..95f349825943 100644
--- a/pkgs/by-name/sq/sqruff/package.nix
+++ b/pkgs/by-name/sq/sqruff/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sqruff";
-  version = "0.44.0";
+  version = "0.45.0";
 
   src = fetchFromGitHub {
     owner = "quarylabs";
     repo = "sqruff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TVdhlgwtgcOeDMkOOrDBp462ytw1qsrcrrSSJMwz3Nw=";
+    hash = "sha256-sHiSJdIekFMPUxvw+6hYNCA4HMmlIgvx2QzGguvpn0c=";
   };
 
-  cargoHash = "sha256-LkTOl9Rmhm+oIiHoGBUYufou5csF83O81zJr8U8kPnI=";
+  cargoHash = "sha256-GNxWmxg7zkDdPcnD4k7Q1tVWYygr1vhACS7DUfzH/D8=";
 
   # Disable the `python` feature which doesn't work on Nix yet
   buildNoDefaultFeatures = true;

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktn-cli: 0.25.2 -> 0.25.3
Date: Tue, 29 Dec 2026 21:50:26 +0000
Message-ID: <609149.patch.503c7218af02@nixpkgs.nixlore.dev>
In-Reply-To: <609149@nixpkgs.nixlore.dev>
References: <609149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609149/commits/503c7218af02c1b7f7a8d3d4086bbe1b2923cea6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdktn-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cd/cdktn-cli/package.nix b/pkgs/by-name/cd/cdktn-cli/package.nix
index e7a1e235973a..2e30d2c4f837 100644
--- a/pkgs/by-name/cd/cdktn-cli/package.nix
+++ b/pkgs/by-name/cd/cdktn-cli/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdktn-cli";
-  version = "0.25.2";
+  version = "0.25.3";
 
   src = fetchFromGitHub {
     owner = "open-constructs";
     repo = "cdk-terrain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SAGwaC1MwMJQeulWpdODaoYFheDPwZa1k3OYK6d3pRo=";
+    hash = "sha256-fbOBJcD7mHsDjE40eFYYTpvJzamAWatY5vYVREfMbFw=";
   };
 
   pnpmWorkspaces = [ "cdktn-cli..." ];
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     fetcherVersion = 3;
-    hash = "sha256-VzT7a6xz/VAKkEOx6TkaO9TukO/ljPgDaqV1b2gG8L0=";
+    hash = "sha256-+h3wSw6JKgwZGrKPhlYhm9eS+18cPxI65+OfL26SzNM=";
     pnpm = pnpm_10;
   };
 

From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: 28.4.0 -> 28.5.0
Date: Sat, 19 Dec 2026 18:04:22 +0000
Message-ID: <604745.patch.92fed95d2876@nixpkgs.nixlore.dev>
In-Reply-To: <604745@nixpkgs.nixlore.dev>
References: <604745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604745/commits/92fed95d287618c4b4ce07ce9a9186c6f723e42c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/go-gitea/gitea/compare/v28.4.0...v28.5.0

Changelog: https://github.com/go-gitea/gitea/releases/tag/v28.5.0
(cherry picked from commit 7e6c3c236e21a30cfedffb9f0216f0ef453e4c96)
---
 pkgs/by-name/gi/gitea/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index 14ba97e06ef3..e6dc42e2437e 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -22,7 +22,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gitea";
-  version = "28.4.0";
+  version = "28.5.0";
 
   outputs = [
     "out"
@@ -33,12 +33,12 @@ buildGo127Module (finalAttrs: {
     owner = "go-gitea";
     repo = "gitea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YR9IrLGPRuxiuoIoBwd9MsX+S3r/pqw/D4H5qtRsrmg=";
+    hash = "sha256-T8In4CjC3Uzk2dwJgJCfJBYktE952B819SDdG0zpEyM=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-DHRcBNzoR3w9T0e20qiX6VD7STH30ql0pRBUbyNeKTU=";
+  vendorHash = "sha256-Yv2EbDBN1F3jtR4MW6J1bHqHrjgPFFWLZXvUoY/EXbo=";
 
   postPatch = ''
     substituteInPlace modules/setting/server.go \

From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/57] victorialogs: 1.55.0 -> 1.56.0
Date: Sat, 26 Dec 2026 21:42:14 +0000
Message-ID: <607782.patch.79f4bd7b22b0@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/79f4bd7b22b0012a3633abc749874ac9cece5f1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VictoriaMetrics/VictoriaLogs/compare/v1.55.0...v1.56.0

Changelog: https://github.com/VictoriaMetrics/VictoriaLogs/releases/tag/v1.56.0
(cherry picked from commit e2e06e56ccbf49b85fda920e9db558b78e2caed0)
---
 pkgs/by-name/vi/victorialogs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
index 9149d96357fe..f01c2fa9f010 100644
--- a/pkgs/by-name/vi/victorialogs/package.nix
+++ b/pkgs/by-name/vi/victorialogs/package.nix
@@ -10,13 +10,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "VictoriaLogs";
-  version = "1.55.0";
+  version = "1.56.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaLogs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+QqlOkAa9/IXzISK3iYj37FgWZgqZu7hH7CD+qYqmS8=";
+    hash = "sha256-4yBhcs7WHhTcRWJwmtVpTdCLAEnoaXpdFKNal783xxo=";
   };
 
   vendorHash = null;

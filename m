From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victorialogs: 1.56.0 -> 1.57.0
Date: Fri, 25 Dec 2026 15:19:15 +0000
Message-ID: <607254.patch.f94a1121d8df@nixpkgs.nixlore.dev>
In-Reply-To: <607254@nixpkgs.nixlore.dev>
References: <607254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607254/commits/f94a1121d8dfd33ef88729aa1d65d5c1b3a15d1e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VictoriaMetrics/VictoriaLogs/compare/v1.56.0...v1.57.0

Changelog: https://github.com/VictoriaMetrics/VictoriaLogs/releases/tag/v1.57.0
---
 pkgs/by-name/vi/victorialogs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
index f01c2fa9f010..9d3191670f19 100644
--- a/pkgs/by-name/vi/victorialogs/package.nix
+++ b/pkgs/by-name/vi/victorialogs/package.nix
@@ -10,13 +10,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "VictoriaLogs";
-  version = "1.56.0";
+  version = "1.57.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaLogs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4yBhcs7WHhTcRWJwmtVpTdCLAEnoaXpdFKNal783xxo=";
+    hash = "sha256-A1rIHvu97Ag4rhkiHmiNid4UfLAjzCxHW+WCFqZ5Rdg=";
   };
 
   vendorHash = null;

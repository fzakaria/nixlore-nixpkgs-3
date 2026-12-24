From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] victoriametrics: 1.158.0 -> 1.159.0
Date: Thu, 24 Dec 2026 09:41:41 +0000
Message-ID: <606832.patch.a1d8587d95e1@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/a1d8587d95e15b494f5608dce0536e838ec4b461
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VictoriaMetrics/VictoriaMetrics/compare/v1.158.0...v1.159.0

Changelog: https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.159.0
(cherry picked from commit b5b05b6a6cc05978a5b738ea6c1fb1e1f0e5fae2)
---
 pkgs/by-name/vi/victoriametrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index dd291edf1828..e1bb0e487e92 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -15,13 +15,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "VictoriaMetrics";
-  version = "1.158.0";
+  version = "1.159.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaMetrics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NjT3jE23WHt+j7I+aw6wJx4+VstrQDwIPfjZ56mPdRo=";
+    hash = "sha256-rVDrSoVdpy5Rmdg4GRvYf9zPjlCv4PYUPWsBFn1wf/w=";
   };
 
   vendorHash = null;

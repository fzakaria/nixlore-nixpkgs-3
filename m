From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: 1.158.0 -> 1.159.0
Date: Tue, 22 Dec 2026 02:50:14 +0000
Message-ID: <605828.patch.b5b05b6a6cc0@nixpkgs.nixlore.dev>
In-Reply-To: <605828@nixpkgs.nixlore.dev>
References: <605828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605828/commits/b5b05b6a6cc05978a5b738ea6c1fb1e1f0e5fae2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VictoriaMetrics/VictoriaMetrics/compare/v1.158.0...v1.159.0

Changelog: https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.159.0
---
 pkgs/by-name/vi/victoriametrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index e1837d006f60..0718ba06c09b 100644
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

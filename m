From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterjs-server: 1.6.1 -> 1.6.2
Date: Sun, 20 Dec 2026 21:30:04 +0000
Message-ID: <605226.patch.452182c1f215@nixpkgs.nixlore.dev>
In-Reply-To: <605226@nixpkgs.nixlore.dev>
References: <605226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605226/commits/452182c1f2151cfe4576947c94f370cd20880060
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matter-js/matterjs-server/compare/v1.6.1...v1.6.2

Changelog: https://github.com/matter-js/matterjs-server/blob/refs/tags/v1.6.2/CHANGELOG.md
(cherry picked from commit 5549113c0cd3c09ee80465827fcf103c617e3ff8)
---
 pkgs/by-name/ma/matterjs-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matterjs-server/package.nix b/pkgs/by-name/ma/matterjs-server/package.nix
index 62c37e1f1c8a..20e9b8cdae0f 100644
--- a/pkgs/by-name/ma/matterjs-server/package.nix
+++ b/pkgs/by-name/ma/matterjs-server/package.nix
@@ -12,7 +12,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "matterjs-server";
-  version = "1.6.1";
+  version = "1.6.2";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -20,10 +20,10 @@ buildNpmPackage (finalAttrs: {
     owner = "matter-js";
     repo = "matterjs-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PUXWxsPzHoJryixXTUIHvKLjqZGc4lvRGyZl8c/TT5I=";
+    hash = "sha256-dghqiF6BiQvSphfTg2vU4MXzVJqcIzHlbZ7pg6H3MRY=";
   };
 
-  npmDepsHash = "sha256-6y1aus/TvaRovuvRgJVBRDhvfwdWaPrBttp5TYT3joI=";
+  npmDepsHash = "sha256-p6Zk1ll4e+LyFRyxaThSn4/hZHwCsXZJEn+p/RbiBmo=";
 
   nativeBuildInputs = [
     makeBinaryWrapper

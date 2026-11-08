From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencode-browse: 0.4.0 -> 0.5.0
Date: Sun, 08 Nov 2026 20:40:43 +0000
Message-ID: <585097.patch.082e84b632cc@nixpkgs.nixlore.dev>
In-Reply-To: <585097@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097/commits/082e84b632cc1e0d7343076034af6a44f79fad29
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-browse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
index f61df20d1f62..6d1d60fe77b0 100644
--- a/pkgs/by-name/op/opencode-browse/package.nix
+++ b/pkgs/by-name/op/opencode-browse/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "opencode-browse";
-  version = "0.4.0";
+  version = "0.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "browse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jo+bZHBcBQsBGRzvGEZblc01Ywm+k5nKvKr2KdoQa08=";
+    hash = "sha256-aqNvobvbLY3mm+Qt5F6v5Qvk0CcgAc5vZfMEwqIkG+o=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/rust";
-  cargoHash = "sha256-YNt+tMgSGua4dGsxd6gpw/jK5HfEtQdLgS/rhBx/wQA=";
+  cargoHash = "sha256-BFR3kD2Ow30oBhhDVw5Fe8jGybudZti2V9I3UOWSlT4=";
 
   # The integration suites launch real browsers and exercise self-updates.
   checkType = "debug";

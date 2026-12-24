From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails3: 3.1.0 -> 3.2.0
Date: Thu, 24 Dec 2026 03:33:03 +0000
Message-ID: <606766.patch.807aceb5b502@nixpkgs.nixlore.dev>
In-Reply-To: <606766@nixpkgs.nixlore.dev>
References: <606766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606766/commits/807aceb5b5026e67c8847347e63477f59edb6bf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wails3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wails3/package.nix b/pkgs/by-name/wa/wails3/package.nix
index 64e98f508acc..8d8fec4c227a 100644
--- a/pkgs/by-name/wa/wails3/package.nix
+++ b/pkgs/by-name/wa/wails3/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "wails3";
-  version = "3.1.0";
+  version = "3.2.0";
 
   __structuredAttrs = true;
 
@@ -18,12 +18,12 @@ buildGoModule (finalAttrs: {
     owner = "wailsapp";
     repo = "wails";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Eqi2QEOdgjeJXYRtFJSYgqovDXn8PFoF5QExwhFg/+8=";
+    hash = "sha256-DA8xL6wm2kWY/cTBF7yXeHMz7nQHreiED0DrmyeZ4gc=";
   };
 
   sourceRoot = "source/v3";
 
-  vendorHash = "sha256-VmWjstXfAcbNf/3XpP6pUPbq5K3EApSCANFVzKsruVE=";
+  vendorHash = "sha256-63RLPoD8i6ojAYcUApaI84EIj9ExklrkoJd4j/9KAoM=";
 
   subPackages = [ "cmd/wails3" ];
 

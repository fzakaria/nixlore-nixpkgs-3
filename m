From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot-node-agent: 1.38.3 -> 1.38.4
Date: Tue, 15 Dec 2026 18:12:02 +0000
Message-ID: <602891.patch.ccc2fe5b5e2c@nixpkgs.nixlore.dev>
In-Reply-To: <602891@nixpkgs.nixlore.dev>
References: <602891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602891/commits/ccc2fe5b5e2c55cc02c93de2b1d3173de059f19a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot-node-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coroot-node-agent/package.nix b/pkgs/by-name/co/coroot-node-agent/package.nix
index 4392e6bae07c..e8bcebb2d2c9 100644
--- a/pkgs/by-name/co/coroot-node-agent/package.nix
+++ b/pkgs/by-name/co/coroot-node-agent/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "coroot-node-agent";
-  version = "1.38.3";
+  version = "1.38.4";
 
   src = fetchFromGitHub {
     owner = "coroot";
     repo = "coroot-node-agent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-whN5u2i1NWkMwhfys1s/KaDkDR5zANUJE/5+7Whr/JA=";
+    hash = "sha256-/5n7ORXu+egafPMk2vV8RhN+RYh5qGLUBlor1873H3g=";
   };
 
-  vendorHash = "sha256-F5vu40g4KCmFIsU0zA6/4bBtTKtZ5oXWwQjTtoD62K0=";
+  vendorHash = "sha256-0/ZCE+EWiIElFl4wOlSuTVmhCMRwyvdEuVzbkQOoq8E=";
 
   buildInputs = [ systemdLibs ];
 

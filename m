From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-hub: 4.2.1 -> 5.1.0
Date: Fri, 25 Dec 2026 14:20:53 +0000
Message-ID: <607233.patch.d88f4246df5f@nixpkgs.nixlore.dev>
In-Reply-To: <607233@nixpkgs.nixlore.dev>
References: <607233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607233/commits/d88f4246df5f382b2f41af3fbbe8cd8a8562fe38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-hub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-hub/package.nix b/pkgs/by-name/mc/mcp-hub/package.nix
index 2cca4a2538b7..8618a6b77160 100644
--- a/pkgs/by-name/mc/mcp-hub/package.nix
+++ b/pkgs/by-name/mc/mcp-hub/package.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mcp-hub";
-  version = "4.2.1";
+  version = "5.1.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ravitemer";
     repo = "mcp-hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KakvXZf0vjdqzyT+LsAKHEr4GLICGXPmxl1hZ3tI7Yg=";
+    hash = "sha256-YfGvWx/SGmfJMTYB28Edk2Wm+hQtOMRDo3vpL9H9f18=";
   };
 
-  npmDepsHash = "sha256-nyenuxsKRAL0PU/UPSJsz8ftHIF+LBTGdygTqxti38g=";
+  npmDepsHash = "sha256-8LTgnKKgEQWUhYjOp8lUxY973z/oPTar2BpURxE+1vA=";
 
   passthru.updateScript = nix-update-script { };
 

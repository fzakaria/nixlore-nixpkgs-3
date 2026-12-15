From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.custom-brand-icons: 2026.12.0 -> 2026.12.1
Date: Tue, 15 Dec 2026 17:27:11 +0000
Message-ID: <602869.patch.157ae6962b60@nixpkgs.nixlore.dev>
In-Reply-To: <602869@nixpkgs.nixlore.dev>
References: <602869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602869/commits/157ae6962b60b6508c35f5f72e9eea093e0e6a79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/custom-brand-icons/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
index 8b2a4b8103bb..314fcb739d3d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "custom-brand-icons";
-  version = "2026.12.0";
+  version = "2026.12.1";
 
   src = fetchFromGitHub {
     owner = "elax46";
     repo = "custom-brand-icons";
     tag = finalAttrs.version;
-    hash = "sha256-xUQKSm2lHpPmyPrk8jbkQEDHXO0JBeXfwhwqgflDkhs=";
+    hash = "sha256-htzfbyiVBtm2ZV9oyB3awtDpDxuDOSd0SWV2lG5jIsg=";
   };
 
-  npmDepsHash = "sha256-RIEX7kEpoMEEuESXJASHlKMVY+L+2n/JRWvoRbSEPjM=";
+  npmDepsHash = "sha256-26rQxTc2hxYbmvd1dGjF52RqnKNEAn+JmbIA9XJCXQY=";
 
   buildPhase = ''
     runHook preBuild

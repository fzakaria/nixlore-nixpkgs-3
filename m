From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/86] dux-greeter: 2.2.1 -> 2.2.2
Date: Sat, 08 Aug 2026 19:58:33 +0000
Message-ID: <550583.patch.f8b5c6889bcf@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/f8b5c6889bcf0f1f5175a6b77934bfe6f4740561
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-greeter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dux-greeter/package.nix b/pkgs/by-name/du/dux-greeter/package.nix
index 223221a6a283..7a2824db6708 100644
--- a/pkgs/by-name/du/dux-greeter/package.nix
+++ b/pkgs/by-name/du/dux-greeter/package.nix
@@ -10,7 +10,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "dux-greeter";
-  version = "2.2.1";
+  version = "2.2.2";
 
   __structuredAttrs = true;
 
@@ -18,11 +18,11 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-greeter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LWb1Pz5Ns6rwtGbxheZhI+N1RnOUrGzf51T1PtKphRY=";
+    hash = "sha256-o3S+3Av0MBvf6g1IGv64QZvFyFRRB55vqmLsSqzbgU4=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-MTl6SVQQ24cOLMUSINdCFwD/XmaI4jGDexLl3vDLbQ0=";
+  vendorHash = "sha256-woqG5FkLqVUeZt1dmdCAtrSf616WAaYAIsLX3meGjzc=";
 
   modRoot = "core";
   subPackages = [ "cmd/dms-greeter" ];

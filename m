From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] dux-greeter: 2.2.0 -> 2.2.1
Date: Sat, 19 Dec 2026 09:54:39 +0000
Message-ID: <604588.patch.860f57cdc9f6@nixpkgs.nixlore.dev>
In-Reply-To: <604588@nixpkgs.nixlore.dev>
References: <604588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604588/commits/860f57cdc9f6c8c601404ce27c7ff0bec22b5c47
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-greeter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-greeter/package.nix b/pkgs/by-name/du/dux-greeter/package.nix
index e0097da5f8ed..223221a6a283 100644
--- a/pkgs/by-name/du/dux-greeter/package.nix
+++ b/pkgs/by-name/du/dux-greeter/package.nix
@@ -10,7 +10,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "dux-greeter";
-  version = "2.2.0";
+  version = "2.2.1";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-greeter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AUjjLDpeIR5zvnH+TgrmB0aQyMWYF6eAQgGX5uqYiuQ=";
+    hash = "sha256-LWb1Pz5Ns6rwtGbxheZhI+N1RnOUrGzf51T1PtKphRY=";
     fetchSubmodules = true;
   };
 

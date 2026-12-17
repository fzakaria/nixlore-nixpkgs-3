From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-tool-tui: 0.9.0 -> 0.10.1
Date: Thu, 17 Dec 2026 12:03:42 +0000
Message-ID: <603655.patch.dd14cd931aea@nixpkgs.nixlore.dev>
In-Reply-To: <603655@nixpkgs.nixlore.dev>
References: <603655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603655/commits/dd14cd931aea5d781595e736d98bbcea5a43e963
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-tool-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/framework-tool-tui/package.nix b/pkgs/by-name/fr/framework-tool-tui/package.nix
index 1e12c4974897..5ac3a1f5505f 100644
--- a/pkgs/by-name/fr/framework-tool-tui/package.nix
+++ b/pkgs/by-name/fr/framework-tool-tui/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "framework-tool-tui";
-  version = "0.9.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "grouzen";
     repo = "framework-tool-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L3rxEt38bKaXOWsWCSTEtgDahaWY3Y/ZO+r7uQ/Nrhg=";
+    hash = "sha256-o2NbE+BverBbAiAfXP05Q9c53GEevxeGenX0vBuBZjM=";
   };
 
-  cargoHash = "sha256-sTSZk4wlq8Fo5UBMB1+q3ObytrM/06qZK/6PPy5OO8A=";
+  cargoHash = "sha256-PFWNQWLZ9zyRb0rgRpafBGi6hxgPJDitvmxE3Co0JMU=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s-search: 0.8.1 -> 0.8.2
Date: Tue, 29 Dec 2026 22:14:55 +0000
Message-ID: <609167.patch.df72319b5ba8@nixpkgs.nixlore.dev>
In-Reply-To: <609167@nixpkgs.nixlore.dev>
References: <609167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609167/commits/df72319b5ba86f266b8858ed44a7515b52bb17b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s-/s-search/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s-/s-search/package.nix b/pkgs/by-name/s-/s-search/package.nix
index 33cf90c33cee..60cb2b5726d1 100644
--- a/pkgs/by-name/s-/s-search/package.nix
+++ b/pkgs/by-name/s-/s-search/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "s-search";
-  version = "0.8.1";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "zquestz";
     repo = "s";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b7xCECf5hOZZn/GQnESG4gAzAR5ByiZIZbDHB8pZ1+A=";
+    hash = "sha256-L2MyqY9gmEOA+qwThbcTaDmsvPjGLncKZk4PF8+3080=";
   };
 
-  vendorHash = "sha256-ITK4xFT4m0AGcj2bB7mvIQ3+6qyFVZACXPjhVx5aLx4=";
+  vendorHash = "sha256-H9rR+UESsJ4GqhNtphY3kGTPAtKIzcMdCyrCX9ky204=";
 
   ldflags = [
     "-s"

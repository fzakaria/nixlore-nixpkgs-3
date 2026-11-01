From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-fibers: 1.4.3 -> 2.0.2
Date: Sun, 01 Nov 2026 01:05:07 +0000
Message-ID: <581609.patch.23be7a004ff6@nixpkgs.nixlore.dev>
In-Reply-To: <581609@nixpkgs.nixlore.dev>
References: <581609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581609/commits/23be7a004ff642d72526731ff1eaf2eb087a0f5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-fibers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-fibers/package.nix b/pkgs/by-name/gu/guile-fibers/package.nix
index c22838c5418c..53e1dd50c2be 100644
--- a/pkgs/by-name/gu/guile-fibers/package.nix
+++ b/pkgs/by-name/gu/guile-fibers/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-fibers";
-  version = "1.4.3";
+  version = "2.0.2";
 
   src = fetchFromCodeberg {
     owner = "guile";
     repo = "fibers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RiZYHnlvUd1/LAJ7YpOdoMFGpwtGsnp+aDQjxoBPCuA=";
+    hash = "sha256-+1xU6PummTMLNI6LglrThT3sQegJeZ/3pQRSAwj/5nU=";
   };
 
   strictDeps = true;

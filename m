From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julius-go: 1.7.9 -> 1.7.14
Date: Mon, 28 Dec 2026 19:12:38 +0000
Message-ID: <608617.patch.f724fc593640@nixpkgs.nixlore.dev>
In-Reply-To: <608617@nixpkgs.nixlore.dev>
References: <608617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608617/commits/f724fc59364024f6f6e75566a699cde2772fa9da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/julius-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/julius-go/package.nix b/pkgs/by-name/ju/julius-go/package.nix
index 11a55700ffc9..61cf9e8946f9 100644
--- a/pkgs/by-name/ju/julius-go/package.nix
+++ b/pkgs/by-name/ju/julius-go/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "julius-go";
-  version = "1.7.9";
+  version = "1.7.14";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "praetorian-inc";
     repo = "julius";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qhWna+0RK+NrTePN+SWj2p7T80/8DisY/HNNYaVoKTY=";
+    hash = "sha256-ngZajd8EAgKZs5mQumUiXoMLUrAF8SJcK0bnL7uOEdQ=";
   };
 
   vendorHash = "sha256-SQCt/bxG8/ejAkosNaJ3mYIpK0bHhSUo6n5BK10upQc=";

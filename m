From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotosocial: 0.22.3 -> 0.22.6
Date: Wed, 16 Dec 2026 19:10:19 +0000
Message-ID: <603351.patch.8fa49078faa2@nixpkgs.nixlore.dev>
In-Reply-To: <603351@nixpkgs.nixlore.dev>
References: <603351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603351/commits/8fa49078faa2372bb05e27d473f6f9fba53a7adb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8913291c35fc5849d981418f8af01273b0fdc69c)
---
 pkgs/by-name/go/gotosocial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 99b38948f923..4575970520a0 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -23,7 +23,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gotosocial";
-  version = "0.22.3";
+  version = "0.22.6";
 
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
     owner = "superseriousbusiness";
     repo = "gotosocial";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kDFfM47FQzZzkMUEPnYFi0Frm2DNL240O3T4qggYn8I=";
+    hash = "sha256-8LXkIzCu4HRFo5JhmiajuBKoGhEXae4l21xOaHIRT+c=";
   };
 
   vendorHash = null;

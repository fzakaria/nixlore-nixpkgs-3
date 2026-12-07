From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/48] gotosocial: 0.22.3 -> 0.22.6
Date: Mon, 07 Dec 2026 12:51:23 +0000
Message-ID: <598753.patch.ed6cd5463d26@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/ed6cd5463d2641636cd99ea2e93dbd598d579acf
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

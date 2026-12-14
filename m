From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfsort: 0.7.5 -> 0.8.1
Date: Mon, 14 Dec 2026 14:24:35 +0000
Message-ID: <602342.patch.0bcfb2ef6ff2@nixpkgs.nixlore.dev>
In-Reply-To: <602342@nixpkgs.nixlore.dev>
References: <602342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602342/commits/0bcfb2ef6ff224c2ee9cdb38fa47422a286e68fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfsort/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tfsort/package.nix b/pkgs/by-name/tf/tfsort/package.nix
index 9de8eea126f4..7c2ba548dd94 100644
--- a/pkgs/by-name/tf/tfsort/package.nix
+++ b/pkgs/by-name/tf/tfsort/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tfsort";
-  version = "0.7.5";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "AlexNabokikh";
     repo = "tfsort";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7Pn0yAcJBEoX0Q5IAdm9vVfQ4vwd60okt4sily96PKA=";
+    hash = "sha256-un5OMk4xrKVLRrdxzKU8Cmeb+l1RtyjNzmbXbDd0Ico=";
   };
 
-  vendorHash = "sha256-0+oHc2R9C7XEXgpH4VqtMgdOcI8yU6L5hF77PrEkDi4=";
+  vendorHash = "sha256-nDKPO7Fnip74SHbki02BOsbv9L5UwWakTdRhLwXZ5Cw=";
 
   ldflags = [
     "-s"

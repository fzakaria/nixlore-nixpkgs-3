From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresidfp: 1.3.0 -> 1.3.1
Date: Mon, 28 Dec 2026 03:51:37 +0000
Message-ID: <608335.patch.897327efec60@nixpkgs.nixlore.dev>
In-Reply-To: <608335@nixpkgs.nixlore.dev>
References: <608335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608335/commits/897327efec6041cfdae974928f1891786a9b78b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresidfp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libresidfp/package.nix b/pkgs/by-name/li/libresidfp/package.nix
index f217d3cab464..09af0eb90f3b 100644
--- a/pkgs/by-name/li/libresidfp/package.nix
+++ b/pkgs/by-name/li/libresidfp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libresidfp";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "libresidfp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MvPunmRmrjiEWE2434OzMPP7zkPHtoRWDzH6KknWtBA=";
+    hash = "sha256-MWlge7gGsdt/EMAd9AJhTxBUZzvflUAkABv1UgsBpQc=";
   };
 
   strictDeps = true;

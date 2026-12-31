From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gridline: 0.7.9 -> 0.8.0
Date: Thu, 31 Dec 2026 16:07:14 +0000
Message-ID: <609882.patch.ce5e990ca01b@nixpkgs.nixlore.dev>
In-Reply-To: <609882@nixpkgs.nixlore.dev>
References: <609882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609882/commits/ce5e990ca01bd64d7c0448dd4d5c64dc87340eef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231160714.bubaBP-QgMICuiWPpS4zcG4JMT857lGsX6eUB_PNoMY@z>

---
 pkgs/by-name/gr/gridline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gridline/package.nix b/pkgs/by-name/gr/gridline/package.nix
index 6104efa7cef9..1f212d7c6ee6 100644
--- a/pkgs/by-name/gr/gridline/package.nix
+++ b/pkgs/by-name/gr/gridline/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gridline";
-  version = "0.7.9";
+  version = "0.8.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lolitemaultes";
     repo = "Gridline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MTBOW+jFQoIdaPtzX5ALSOkZY/Mn+UC/F2qWdtZkUGU=";
+    hash = "sha256-1xWeHGiHyiasidINwlDAYv2XQiL5t4/qTTfLvLrdSU4=";
   };
 
   nativeBuildInputs = [

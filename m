From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] dux-search: 2.1.1 -> 2.2.0
Date: Sat, 19 Dec 2026 09:39:59 +0000
Message-ID: <604580.patch.ef7aebf0ed83@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/ef7aebf0ed83af2cc7658d8b7ae55aa5d9570ab9
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-search/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-search/package.nix b/pkgs/by-name/du/dux-search/package.nix
index fb5b003501f4..539871d92df2 100644
--- a/pkgs/by-name/du/dux-search/package.nix
+++ b/pkgs/by-name/du/dux-search/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-search";
-  version = "2.1.1";
+  version = "2.2.0";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-search";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/zbzTMX+LW5tUin2BkflxNx80I/dXywlr0b0j5xEtMk=";
+    hash = "sha256-T5lT4oU2JyAGzxCL1VsHUql5kA5u4QCR2gGGRxacIfQ=";
   };
 
   vendorHash = "sha256-MkRBJPsHHgH2z/hTt8Z6SM/+KNQ8PuipBALW8qbJldE=";

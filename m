From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] augustus-go: 0.14.68 -> 0.17.0
Date: Sat, 19 Dec 2026 09:40:06 +0000
Message-ID: <604580.patch.fba2299611b9@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/fba2299611b9c89f2e44263c9bc661dcdf87a0a4
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/augustus-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/augustus-go/package.nix b/pkgs/by-name/au/augustus-go/package.nix
index ec3176ab950c..5668077a1d2e 100644
--- a/pkgs/by-name/au/augustus-go/package.nix
+++ b/pkgs/by-name/au/augustus-go/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "augustus-go";
-  version = "0.14.68";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "augustus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ms+jyV9KwBavCLjHFg/3167QKBlrXFWXoZBU6/VJrzs=";
+    hash = "sha256-Hy1wU+poCxyRAKnDVhvLPY/2NDOpOtaG9h1+I/d1N7o=";
   };
 
-  vendorHash = "sha256-51h+WNPJMo4GNIhrObGZ51IevENPLW/ukx1Sw7ikGH8=";
+  vendorHash = "sha256-Ni7pSiOZN1PxDpHRPPz0KY7Pga/q6YakObflP1ifsrM=";
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 

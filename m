From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aqua: 2.66.1 -> 2.66.7
Date: Fri, 01 Jan 2027 02:18:49 +0000
Message-ID: <610025.patch.d6287325bb56@nixpkgs.nixlore.dev>
In-Reply-To: <610025@nixpkgs.nixlore.dev>
References: <610025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610025/commits/d6287325bb56c8964c725c4f3ded67e4dc7d5624
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aqua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aq/aqua/package.nix b/pkgs/by-name/aq/aqua/package.nix
index 81efc401b06f..a7caca7f5bca 100644
--- a/pkgs/by-name/aq/aqua/package.nix
+++ b/pkgs/by-name/aq/aqua/package.nix
@@ -13,7 +13,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "aqua";
-  version = "2.66.1";
+  version = "2.66.7";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "aquaproj";
     repo = "aqua";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IrJb2TIKgcSffQ4IKmivDEeG2+YJkQN6B1j7+EEKaDk=";
+    hash = "sha256-Hxta9IbbJM23fcelMJjfZZEVUE1vrNkJHO/97W2A3O8=";
   };
 
-  vendorHash = "sha256-xgFQ2iVUbSRupTdCOBe258D5t7kXVP0xEwkuvm+HRgY=";
+  vendorHash = "sha256-vfcn159sLGj8AqcR29sk9fMuDftw0Tubfu1FsaXcS1Y=";
 
   subPackages = [ "cmd/aqua" ];
 

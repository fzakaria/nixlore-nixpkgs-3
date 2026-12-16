From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-keylookup: 0.10.0 -> 0.11.0
Date: Wed, 16 Dec 2026 22:42:12 +0000
Message-ID: <603436.patch.a1544a98dc2e@nixpkgs.nixlore.dev>
In-Reply-To: <603436@nixpkgs.nixlore.dev>
References: <603436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603436/commits/a1544a98dc2ea42f9920e1fc755593fb292b034e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-keylookup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/age-keylookup/package.nix b/pkgs/by-name/ag/age-keylookup/package.nix
index 7589dd51e378..64d33ce01f45 100644
--- a/pkgs/by-name/ag/age-keylookup/package.nix
+++ b/pkgs/by-name/ag/age-keylookup/package.nix
@@ -6,18 +6,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "age-keylookup";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "torchwood";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eSDbIOzWKRlmGXj+/LlaT22HDC77Uyz96fTTR9vWbWk=";
+    hash = "sha256-6rhEmNSekAFkp9SMeVBFdK2kFhd4ql3lrXJLJjTnh5Q=";
   };
 
   subPackages = [ "cmd/age-keylookup" ];
 
-  vendorHash = "sha256-S1/PInF5TvvuY/lcn5DPQS5NJJaiH3y1gXZZzJzWvtU=";
+  vendorHash = "sha256-GDi5ojs166WFP56rxUOAlfXN3zk/lqWfnf2y+irmcIw=";
 
   passthru.updateScript = nix-update-script { };
 

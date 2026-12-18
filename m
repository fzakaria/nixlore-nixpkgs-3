From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnd: 0.21.8-beta -> 0.22.0-beta
Date: Fri, 18 Dec 2026 20:28:32 +0000
Message-ID: <604385.patch.e54c2d9f2e11@nixpkgs.nixlore.dev>
In-Reply-To: <604385@nixpkgs.nixlore.dev>
References: <604385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604385/commits/e54c2d9f2e11d4b1cbc34f1a7d502d0e8af97026
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index b36509096b27..13e4740612ab 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -23,16 +23,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lnd";
-  version = "0.21.8-beta";
+  version = "0.22.0-beta";
 
   src = fetchFromGitHub {
     owner = "lightningnetwork";
     repo = "lnd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cWBNYM9PnsQ6/lThlINPfWvwNly8ixoYkWTXJBsbHvk=";
+    hash = "sha256-I3NXlnjxgozpyczg9eQq8YtwujL0eNlQ9KPBdKs3DxI=";
   };
 
-  vendorHash = "sha256-gcKnoxS0M26Jv1guEzQSUtGVr5I+8EBSrzRVU0pE1fU=";
+  vendorHash = "sha256-Mo4zI5q0yzo0GxTxUCDUqivDZ0YWTB0Y7IpjuoQ+Urc=";
 
   subPackages = [
     "cmd/lncli"

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlc: 1.31.1 -> 1.32.0
Date: Wed, 23 Dec 2026 19:09:19 +0000
Message-ID: <606580.patch.75c76b9acfb2@nixpkgs.nixlore.dev>
In-Reply-To: <606580@nixpkgs.nixlore.dev>
References: <606580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606580/commits/75c76b9acfb21056bce2ae45d64fccf5a8831b78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sqlc/package.nix b/pkgs/by-name/sq/sqlc/package.nix
index eca36eae22f0..9fe4013647e4 100644
--- a/pkgs/by-name/sq/sqlc/package.nix
+++ b/pkgs/by-name/sq/sqlc/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "sqlc";
-  version = "1.31.1";
+  version = "1.32.0";
 
   src = fetchFromGitHub {
     owner = "sqlc-dev";
     repo = "sqlc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/skb7p3s9TaQE699UCprk1D6S+G/T8Ek9/ADOtS/n44=";
+    hash = "sha256-8YJGSfnOkf5fXL1T4GvDIrBbU67sSeDuE3kBY3a9u7w=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-+kSAupLQwTzJdgnhlqulEtRcDj9gqSq8uTnWNyDLZew=";
+  vendorHash = "sha256-LxytAz3iRwE5Hspcijp11eJYmrqz2WhRDCwfWvLi+ag=";
 
   subPackages = [ "cmd/sqlc" ];
 

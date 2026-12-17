From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripwire: 0.7.1 -> 0.7.3
Date: Thu, 17 Dec 2026 08:50:28 +0000
Message-ID: <603591.patch.d1cac9fb85e0@nixpkgs.nixlore.dev>
In-Reply-To: <603591@nixpkgs.nixlore.dev>
References: <603591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603591/commits/d1cac9fb85e006791d8e0a895f7d2ee5c263b237
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripwire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripwire/package.nix b/pkgs/by-name/ri/ripwire/package.nix
index 70648e87169c..167f9220d396 100644
--- a/pkgs/by-name/ri/ripwire/package.nix
+++ b/pkgs/by-name/ri/ripwire/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripwire";
-  version = "0.7.1";
+  version = "0.7.3";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "redhat-et";
     repo = "ripwire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8I/+NSM3+l1ANTxVckGrEzJPbEoDBUgvJDIq0MYWH2U=";
+    hash = "sha256-8NhJKEk7UMhgT3JrqpAyrR9nozTrXVz7qOMIReqst7M=";
   };
 
   # Unvendor tree-sitter

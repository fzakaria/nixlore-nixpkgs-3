From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgit2: 1.9.7 -> 1.9.8
Date: Tue, 15 Dec 2026 17:29:40 +0000
Message-ID: <602870.patch.55788ad19425@nixpkgs.nixlore.dev>
In-Reply-To: <602870@nixpkgs.nixlore.dev>
References: <602870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602870/commits/55788ad19425405caf071aad277cb06d81485aa8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgit2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index 45f9c529e4bf..3b60095d45d0 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgit2";
-  version = "1.9.7";
+  version = "1.9.8";
   # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
 
   strictDeps = true;
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libgit2";
     repo = "libgit2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kBQqTxMIWMCZJA1SuxVb29Y7k+V1Y2qVR2EntoY4FUo=";
+    hash = "sha256-pDXdd2raiwBAxtG78WiuYn5nYw9FVkzjRLvZE5RtJCw=";
   };
 
   cmakeFlags = [

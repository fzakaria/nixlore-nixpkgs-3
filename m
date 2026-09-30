From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libplist: 2.7.0 -> 2.9.1
Date: Wed, 30 Sep 2026 01:43:40 +0000
Message-ID: <568453.patch.a3abcb93b740@nixpkgs.nixlore.dev>
In-Reply-To: <568453@nixpkgs.nixlore.dev>
References: <568453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568453/commits/a3abcb93b740ccee59821234f1adaf4a4b237c3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libplist/package.nix b/pkgs/by-name/li/libplist/package.nix
index 66a78b3d711c..8f0fbfe1cf1b 100644
--- a/pkgs/by-name/li/libplist/package.nix
+++ b/pkgs/by-name/li/libplist/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libplist";
-  version = "2.7.0";
+  version = "2.9.1";
 
   outputs = [
     "bin"
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libimobiledevice";
     repo = "libplist";
     rev = finalAttrs.version;
-    hash = "sha256-Rc1KwJR+Pb2lN8019q5ywERrR7WA2LuLRiEvNsZSxXc=";
+    hash = "sha256-j7s0+M97EAUd0C/7ySWHKfyAc9i1YqiNgMm+0hM4Q70=";
   };
 
   nativeBuildInputs = [

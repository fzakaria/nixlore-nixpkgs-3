From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] linyaps-box: 2.3.6 -> 2.3.7
Date: Mon, 21 Sep 2026 11:38:17 +0000
Message-ID: <565511.patch.f8d2681da883@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511/commits/f8d2681da88312ea7ec2edbcec23d7d3121e768c
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps-box/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linyaps-box/package.nix b/pkgs/by-name/li/linyaps-box/package.nix
index 26de14781633..eadd2968c89b 100644
--- a/pkgs/by-name/li/linyaps-box/package.nix
+++ b/pkgs/by-name/li/linyaps-box/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linyaps-box";
-  version = "2.3.6";
+  version = "2.3.7";
 
   src = fetchFromGitHub {
     owner = "OpenAtom-Linyaps";
     repo = "linyaps-box";
     rev = finalAttrs.version;
-    hash = "sha256-a6CaQNvpI4YpJUorzliOludeOE1uOkg5jz5MkpUfIFY=";
+    hash = "sha256-ejnOsgQqKMHO/GwY+43mRVUjUnmw6pSo1xcoFfopygM=";
   };
 
   nativeBuildInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps-box: 2.3.6 -> 2.3.7
Date: Thu, 31 Dec 2026 15:56:38 +0000
Message-ID: <609875.patch.f8d2681da883@nixpkgs.nixlore.dev>
In-Reply-To: <609875@nixpkgs.nixlore.dev>
References: <609875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609875/commits/f8d2681da88312ea7ec2edbcec23d7d3121e768c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231155638.AtHt0kGVLA_zez7UCbFwGuVpLbcoBp03TEmm1eozJls@z>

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

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuninameslist: 20260918 -> 20261216
Date: Thu, 17 Dec 2026 07:53:46 +0000
Message-ID: <603560.patch.95bf44312361@nixpkgs.nixlore.dev>
In-Reply-To: <603560@nixpkgs.nixlore.dev>
References: <603560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603560/commits/95bf44312361ece78bb2729771bff5415efedf0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuninameslist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libuninameslist/package.nix b/pkgs/by-name/li/libuninameslist/package.nix
index d85e100fc879..0ef5dcea785a 100644
--- a/pkgs/by-name/li/libuninameslist/package.nix
+++ b/pkgs/by-name/li/libuninameslist/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libuninameslist";
-  version = "20260918";
+  version = "20261216";
 
   src = fetchFromGitHub {
     owner = "fontforge";
     repo = "libuninameslist";
     rev = finalAttrs.version;
-    hash = "sha256-QTrC+j12rf3S7boKrsKUc5qRavXbOoP8K93/+K8Wvag=";
+    hash = "sha256-FqVQfMwGkkmJOjABy8k0dGWHMTEjOp+NtIk4u+pKfy4=";
   };
 
   nativeBuildInputs = [

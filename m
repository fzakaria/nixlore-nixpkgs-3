From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snet: fix version
Date: Sun, 27 Dec 2026 00:03:17 +0000
Message-ID: <607821.patch.d278a8beab77@nixpkgs.nixlore.dev>
In-Reply-To: <607821@nixpkgs.nixlore.dev>
References: <607821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607821/commits/d278a8beab77f315853008e3e6bc4c88d876314f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snet/package.nix b/pkgs/by-name/sn/snet/package.nix
index 6b58ee56338b..fb8b641a0346 100644
--- a/pkgs/by-name/sn/snet/package.nix
+++ b/pkgs/by-name/sn/snet/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "snet";
-  version = "unstable-2021-11-26";
+  version = "0.12.0-unstable-2021-11-26";
 
   src = fetchFromGitHub {
     owner = "monsterxx03";

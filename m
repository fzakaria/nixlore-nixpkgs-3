From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nullfsvfs: 0.28 -> 0.29
Date: Tue, 22 Dec 2026 16:28:34 +0000
Message-ID: <606019.patch.5c657a4fcd6f@nixpkgs.nixlore.dev>
In-Reply-To: <606019@nixpkgs.nixlore.dev>
References: <606019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606019/commits/5c657a4fcd6fc836e9e30334865a9f580cb41965
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nullfsvfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nullfsvfs/default.nix b/pkgs/os-specific/linux/nullfsvfs/default.nix
index 421ceb74603e..629e512f2bd7 100644
--- a/pkgs/os-specific/linux/nullfsvfs/default.nix
+++ b/pkgs/os-specific/linux/nullfsvfs/default.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nullfsvfs";
-  version = "0.28";
+  version = "0.29";
 
   src = fetchFromGitHub {
     owner = "abbbi";
     repo = "nullfsvfs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bKSJRrWpkMvDrsg24ZIDXwed3+rlPyaYkIz4KQ05Q0w=";
+    hash = "sha256-dnu8+f0TxYyfCKk1OGTkGuyvRSmAuPKtqUsXmJWg3cQ=";
   };
 
   hardeningDisable = [ "pic" ];

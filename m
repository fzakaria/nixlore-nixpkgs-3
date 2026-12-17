From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-ofi-nccl: 1.23.0 -> 1.23.1
Date: Thu, 17 Dec 2026 09:56:14 +0000
Message-ID: <603613.patch.08984bc10c9b@nixpkgs.nixlore.dev>
In-Reply-To: <603613@nixpkgs.nixlore.dev>
References: <603613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603613/commits/08984bc10c9be1f511a80ba33410f107d3ff63ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
index a160d31976b4..68ab1852b847 100644
--- a/pkgs/by-name/aw/aws-ofi-nccl/package.nix
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-ofi-nccl";
-  version = "1.23.0";
+  version = "1.23.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-ofi-nccl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4yK/oV6XVHTQ8Ywiw3ephV6bx9m5ly+oxxMRHsFTZkw=";
+    hash = "sha256-5XDEG85VsEnhjLWwXXBPTXnXdeIlOKTC3Lp6GX9q6Qo=";
   };
 
   nativeBuildInputs = [

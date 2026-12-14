From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidiaCtkPackages.nvidia-container-toolkit-docker: 1.20.2 -> 1.20.3
Date: Mon, 14 Dec 2026 23:30:02 +0000
Message-ID: <602561.patch.767b2580560b@nixpkgs.nixlore.dev>
In-Reply-To: <602561@nixpkgs.nixlore.dev>
References: <602561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602561/commits/767b2580560ba54662f4ada433e16cb1f4170416
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index c6560dbc7b6a..7aa3db6d400c 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -12,7 +12,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "nvidia-container-toolkit";
-  version = "1.20.2";
+  version = "1.20.3";
 
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
     owner = "NVIDIA";
     repo = "nvidia-container-toolkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/aiDppChkLJwt8uEkpdatCjN30K9uuxFdX5KZMRGO70=";
+    hash = "sha256-CJ6mTdzf837/5WmUWe1Z1UR2pAEUf0ckN5THa11SMlY=";
   };
 
   outputs = [

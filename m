From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxcd-operator: 0.58.1 -> 0.66.0
Date: Sun, 29 Nov 2026 18:27:25 +0000
Message-ID: <595165.patch.8be1f8ed712f@nixpkgs.nixlore.dev>
In-Reply-To: <595165@nixpkgs.nixlore.dev>
References: <595165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595165/commits/8be1f8ed712fc6bd8dc9a4ee1dfc0127245212d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd-operator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd-operator/package.nix b/pkgs/by-name/fl/fluxcd-operator/package.nix
index 3b1de7601c8e..e834561bfdd6 100644
--- a/pkgs/by-name/fl/fluxcd-operator/package.nix
+++ b/pkgs/by-name/fl/fluxcd-operator/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "fluxcd-operator";
-  version = "0.58.1";
+  version = "0.66.0";
 
   src = fetchFromGitHub {
     owner = "controlplaneio-fluxcd";
     repo = "flux-operator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XGjRP9JvEpuVNKcErTKmKi4TGBADpbI1DDXYDd0Bbb4=";
+    hash = "sha256-91GMg+FViP1d+EShp+wfOKa9MU72IRA3+3w7O6IA9tk=";
   };
 
-  vendorHash = "sha256-9iDxoWnizmTQ4FqxjlGPQO8Au2FxIdcgggtP+3dTOaU=";
+  vendorHash = "sha256-W1yD0kKmujNb/C83KozRXEB9fVJZ9LhIIXgPkRLMKkE=";
 
   ldflags = [
     "-s"

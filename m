From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timewall: 2.1.0 -> 2.1.3
Date: Fri, 18 Dec 2026 12:40:03 +0000
Message-ID: <604195.patch.6c5f158e74f4@nixpkgs.nixlore.dev>
In-Reply-To: <604195@nixpkgs.nixlore.dev>
References: <604195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604195/commits/6c5f158e74f4dd62dd1818507ffb7b911dcd163a
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timewall/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timewall/package.nix b/pkgs/by-name/ti/timewall/package.nix
index 9381e24f6b33..76342482e6a3 100644
--- a/pkgs/by-name/ti/timewall/package.nix
+++ b/pkgs/by-name/ti/timewall/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "timewall";
-  version = "2.1.0";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
     owner = "bcyran";
     repo = "timewall";
     tag = finalAttrs.version;
-    hash = "sha256-6tcIFdDJ297EbP/2wF1AR95Gb4z5ygbjNIT94ccIgxQ=";
+    hash = "sha256-LpWjpOmKpvlfLbqykN/+6DPntBf1YovZAE0c03JUyns=";
   };
 
-  cargoHash = "sha256-hM8sTzYqoybSO3I2cwUpQE0YOO9PEBNYndR1o1+Bx/U=";
+  cargoHash = "sha256-PAFrSx69UllTu7Exm3O/nB78IfWl7v4yUPx0pzh+ADs=";
 
   nativeBuildInputs = [
     pkg-config

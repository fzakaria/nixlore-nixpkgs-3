From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] tenv: 4.16.9 -> 4.17.0
Date: Mon, 28 Dec 2026 00:55:05 +0000
Message-ID: <608285.patch.f0cbc63c2dca@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/f0cbc63c2dca1e0a70023c463d0e758b0a6164b7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
index 27ec1a08e2bd..9f74f0215d7f 100644
--- a/pkgs/by-name/te/tenv/package.nix
+++ b/pkgs/by-name/te/tenv/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tenv";
-  version = "4.16.9";
+  version = "4.17.0";
 
   src = fetchFromGitHub {
     owner = "tofuutils";
     repo = "tenv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9ypMB9cCqCpqh/8xd/cp38qyGqaIiCYG+2HKqk94mOI=";
+    hash = "sha256-jySTF/NVVuflXWIod7Qyezkj956ZzOOeHbkNRT8ecx4=";
   };
 
-  vendorHash = "sha256-HRBkamzY1SPC/Wz+z2aXzwOwniWE90PbIH2GRee3Y3I=";
+  vendorHash = "sha256-nSLWoCq9imK7hCuBAz/kNe3hErqyyJeAzMbM7nmfPoA=";
 
   excludedPackages = [ "tools" ];
 

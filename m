From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mackup: 0.11.4 -> 0.12.0
Date: Sat, 19 Dec 2026 22:25:53 +0000
Message-ID: <604831.patch.d3b8a0d7eb87@nixpkgs.nixlore.dev>
In-Reply-To: <604831@nixpkgs.nixlore.dev>
References: <604831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604831/commits/d3b8a0d7eb87f471ae6a89d5f7feac8e20c2e0e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mackup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
index f7fb8b5095a1..4a75a219cddf 100644
--- a/pkgs/by-name/ma/mackup/package.nix
+++ b/pkgs/by-name/ma/mackup/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mackup";
-  version = "0.11.4";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lra";
     repo = "mackup";
     rev = "${finalAttrs.version}";
-    hash = "sha256-VgtHZwORkia52/bB1w/hH38FFpbsgpRFO1/RVLP1U5M=";
+    hash = "sha256-c6HGexu/HWdmnIEaxDNz1y+RasuosLCrBuLImVjJMmU=";
   };
 
   postPatch = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolt: 2.8.3 -> 2.9.0
Date: Wed, 23 Dec 2026 23:45:31 +0000
Message-ID: <606704.patch.a78e41868e21@nixpkgs.nixlore.dev>
In-Reply-To: <606704@nixpkgs.nixlore.dev>
References: <606704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606704/commits/a78e41868e21140230ae3e81d9c235ad8930ff36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dolt/package.nix b/pkgs/by-name/do/dolt/package.nix
index da81da95affe..53397c8dfb79 100644
--- a/pkgs/by-name/do/dolt/package.nix
+++ b/pkgs/by-name/do/dolt/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "dolt";
-  version = "2.8.3";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "dolthub";
     repo = "dolt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H4zkLDHBYE//cbzH1m2fpbuNA8CLYv6lSxmSXgQaRcs=";
+    hash = "sha256-twiavvNSVIpSADLvhkRosvnlszmD2qO92woOYQb877E=";
   };
 
   modRoot = "./go";
   subPackages = [ "cmd/dolt" ];
-  vendorHash = "sha256-41XizsGWF9ljENjlweh/X2IcD0QylNxAyRKk68ctT+Q=";
+  vendorHash = "sha256-mCcSlFZrnLTgNPImoKT80R3hA8oZeliA15oZYt3d6AA=";
   proxyVendor = true;
   doCheck = false;
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torrserver: 152 -> 153
Date: Sat, 26 Dec 2026 01:15:22 +0000
Message-ID: <607465.patch.0b652c981dca@nixpkgs.nixlore.dev>
In-Reply-To: <607465@nixpkgs.nixlore.dev>
References: <607465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607465/commits/0b652c981dca1b77628594f91d8df8a33c17b7f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torrserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/torrserver/package.nix b/pkgs/by-name/to/torrserver/package.nix
index 630cac801997..cfe7e47a6ae9 100644
--- a/pkgs/by-name/to/torrserver/package.nix
+++ b/pkgs/by-name/to/torrserver/package.nix
@@ -7,15 +7,15 @@
 }:
 buildGoModule rec {
   pname = "torrserver";
-  version = "152";
+  version = "153";
 
   src = fetchFromGitHub {
     owner = "YouROK";
     repo = "TorrServer";
     tag = "MatriX.${version}";
-    sha256 = "sha256-nHvsUtb9jxUVineFEAhtK/NlbbChf9oC+9JhNJcqd4k=";
+    sha256 = "sha256-fXJ6DoOzKBZXprfehskokJPFWazYETKIuvLvW3vlWLM=";
   };
-  vendorHash = "sha256-x67fp19mWBEQUcR+QWyP4MFNVzHqeM9P20xz+H687kM=";
+  vendorHash = "sha256-SkAgOm1rB4G2O/e7wFYP74u44W+Yd3mupnqMrup3aCs=";
 
   modRoot = "server";
   subPackages = [ "cmd" ];

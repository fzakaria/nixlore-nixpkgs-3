From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasticity: 26.2.13 -> 26.2.14
Date: Wed, 16 Dec 2026 10:31:42 +0000
Message-ID: <603141.patch.1306e3badd56@nixpkgs.nixlore.dev>
In-Reply-To: <603141@nixpkgs.nixlore.dev>
References: <603141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603141/commits/1306e3badd5640b0f5aff854279ac7979c128748
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index 909545755f37..3db3b304ca67 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -41,11 +41,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "plasticity";
-  version = "26.2.13";
+  version = "26.2.14";
 
   src = fetchurl {
     url = "https://github.com/nkallen/plasticity/releases/download/v${version}/Plasticity-${version}-1.x86_64.rpm";
-    hash = "sha256-v2DKU6XOpjZUz3oiNjBtLI97UpmNApOVnIpDVD6abdU=";
+    hash = "sha256-rv3DOYd7P7ttwvBFNmL3wTIdMWEFbZUVbnoNGVkx/Lw=";
   };
 
   passthru.updateScript = ./update.sh;

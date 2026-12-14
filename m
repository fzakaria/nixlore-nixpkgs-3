From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-backup: 2.8.3 -> 2.8.5
Date: Mon, 14 Dec 2026 16:47:44 +0000
Message-ID: <602392.patch.cf34e66d42b5@nixpkgs.nixlore.dev>
In-Reply-To: <602392@nixpkgs.nixlore.dev>
References: <602392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602392/commits/cf34e66d42b5e87606c19c86edde41108f46b0e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse-backup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse-backup/package.nix b/pkgs/by-name/cl/clickhouse-backup/package.nix
index 36328f0fb4d9..4180cb743c87 100644
--- a/pkgs/by-name/cl/clickhouse-backup/package.nix
+++ b/pkgs/by-name/cl/clickhouse-backup/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "clickhouse-backup";
-  version = "2.8.3";
+  version = "2.8.5";
 
   src = fetchFromGitHub {
     owner = "Altinity";
     repo = "clickhouse-backup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gnC9RdH3a7TShaATZQrpiVjDOgTCVsVZ0K9SVTTMTnA=";
+    hash = "sha256-omGXgcD0xzkmbwn9Q/vs9AD5JVyh/e0ZTLebHm0cuSY=";
   };
 
-  vendorHash = "sha256-DXmCD6YgwaHfSeTlW/ZOzMa2axNGKJ2yD1vzl//fNB0=";
+  vendorHash = "sha256-i4PIWvdezwkTB4bHC0iCSx1Iq7Ylrxfs+7IoTs/4mnI=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"

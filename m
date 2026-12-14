From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-backup: 2.8.3 -> 2.8.4
Date: Mon, 14 Dec 2026 16:47:44 +0000
Message-ID: <602392.patch.c2da385f198e@nixpkgs.nixlore.dev>
In-Reply-To: <602392@nixpkgs.nixlore.dev>
References: <602392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602392/commits/c2da385f198e2e2e260a87fa3743a3f7992f98e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse-backup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse-backup/package.nix b/pkgs/by-name/cl/clickhouse-backup/package.nix
index 36328f0fb4d9..bbf0380731ac 100644
--- a/pkgs/by-name/cl/clickhouse-backup/package.nix
+++ b/pkgs/by-name/cl/clickhouse-backup/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "clickhouse-backup";
-  version = "2.8.3";
+  version = "2.8.4";
 
   src = fetchFromGitHub {
     owner = "Altinity";
     repo = "clickhouse-backup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gnC9RdH3a7TShaATZQrpiVjDOgTCVsVZ0K9SVTTMTnA=";
+    hash = "sha256-neqC/I37r7sb2kfIaAnMoBg3tZo5u9ZcSOS+hXQ03Mo=";
   };
 
-  vendorHash = "sha256-DXmCD6YgwaHfSeTlW/ZOzMa2axNGKJ2yD1vzl//fNB0=";
+  vendorHash = "sha256-NoJYTxI9oORPKDnbI8OHUKR5n3cpV4M9DGyJrwVloy4=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"

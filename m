From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-siebenmann-zfs-exporter: fix version
Date: Fri, 01 Jan 2027 21:05:07 +0000
Message-ID: <610294.patch.290c42077756@nixpkgs.nixlore.dev>
In-Reply-To: <610294@nixpkgs.nixlore.dev>
References: <610294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610294/commits/290c4207775663299f253c114c35c44d00f394f9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-siebenmann-zfs-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-siebenmann-zfs-exporter/package.nix b/pkgs/by-name/pr/prometheus-siebenmann-zfs-exporter/package.nix
index 360e25b16e4e..48a26972e08e 100644
--- a/pkgs/by-name/pr/prometheus-siebenmann-zfs-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-siebenmann-zfs-exporter/package.nix
@@ -7,7 +7,7 @@
 buildGoModule {
   __structuredAttrs = true;
   pname = "prometheus-siebenmann-zfs-exporter";
-  version = "unstable-2022-08-17";
+  version = "0-unstable-2022-08-17";
 
   src = fetchFromGitHub {
     owner = "siebenmann";

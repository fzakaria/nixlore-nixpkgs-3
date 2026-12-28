From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] prometheus-nginx-exporter: 1.5.4 -> 1.5.5
Date: Mon, 28 Dec 2026 00:54:59 +0000
Message-ID: <608285.patch.f09d80a36b96@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/f09d80a36b969a68728a535154faa0e06f3a7850
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nginx-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix b/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
index 509614daea98..c21cf3eafb68 100644
--- a/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "nginx_exporter";
-  version = "1.5.4";
+  version = "1.5.5";
 
   src = fetchFromGitHub {
     owner = "nginx";
     repo = "nginx-prometheus-exporter";
     rev = "v${version}";
-    sha256 = "sha256-ahrBd1JaGhSoG9UVXKKd0XRqSaHHFO7C4qVHTo1Yoc4=";
+    sha256 = "sha256-sPh4mXiT9uI3da4pHqDEQQqTxg108HBr7klc+bm5Gjs=";
   };
 
-  vendorHash = "sha256-lyjttPfNIGTNW0iLxjP2/J09WmPDhD3jjvzfFi5twLo=";
+  vendorHash = "sha256-VLChlHM/zvx+cAIQu7g0NY9s2IW1GzPXKkLLMVqLw4M=";
 
   ldflags =
     let

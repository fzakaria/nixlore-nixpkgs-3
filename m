From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-podman-exporter: 2.0.0 -> 2.1.0
Date: Sun, 20 Dec 2026 02:49:51 +0000
Message-ID: <604917.patch.6d2dceb9e1e3@nixpkgs.nixlore.dev>
In-Reply-To: <604917@nixpkgs.nixlore.dev>
References: <604917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604917/commits/6d2dceb9e1e3f7e6bf37438f94544ec6f376fcd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-podman-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-podman-exporter/package.nix b/pkgs/by-name/pr/prometheus-podman-exporter/package.nix
index eaf46ae8b22a..b9bd106e44f0 100644
--- a/pkgs/by-name/pr/prometheus-podman-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-podman-exporter/package.nix
@@ -11,13 +11,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-podman-exporter";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "prometheus-podman-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-713r7COiEEO+zGVQPhFoWPpr9ILYxABQrRshvF9bfVU=";
+    hash = "sha256-wBnYq2/Vyy+v+dgdAh/WH0PrxCLet0Mcy8JcjzUFdMc=";
   };
 
   buildInputs = [

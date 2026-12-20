From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-tailscale-exporter: 0.7.1 -> 0.8.0
Date: Sun, 20 Dec 2026 13:46:39 +0000
Message-ID: <605068.patch.e347f65ea4fb@nixpkgs.nixlore.dev>
In-Reply-To: <605068@nixpkgs.nixlore.dev>
References: <605068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605068/commits/e347f65ea4fb623310c90d767bb5c1ed3ee7796a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix b/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
index 24183d2591cb..f2221eba07eb 100644
--- a/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tailscale-exporter";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "adinhodovic";
     repo = "tailscale-exporter";
     tag = finalAttrs.version;
-    hash = "sha256-gkJyd0IgdKxUx0im6EVZ5AzU9SvkIwkWgc0X1J9Oe9M=";
+    hash = "sha256-u5qPXAYXKRaoiopTPIC5pfwRXa95/ByIQvsg2u26yWU=";
   };
 
-  vendorHash = "sha256-vnHAx6S35dHyLscpSMMicswuD1ZClBW6swEvCy0AlHM=";
+  vendorHash = "sha256-KxBZkWl1qWnAT2FvQYGGrM/mnXY+GAQl4/FIxBDgwCI=";
 
   subPackages = [
     "cmd/tailscale-exporter"

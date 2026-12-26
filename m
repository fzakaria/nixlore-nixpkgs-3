From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-dnsmasq-exporter: 0.3.0 -> 0.4.0
Date: Sat, 26 Dec 2026 12:44:42 +0000
Message-ID: <607627.patch.15d2197e3894@nixpkgs.nixlore.dev>
In-Reply-To: <607627@nixpkgs.nixlore.dev>
References: <607627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607627/commits/15d2197e3894919d7fc2b373c7fcc5facb5c028f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-dnsmasq-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-dnsmasq-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnsmasq-exporter/package.nix
index 5645b717742b..75acb8fe1d44 100644
--- a/pkgs/by-name/pr/prometheus-dnsmasq-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-dnsmasq-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "dnsmasq_exporter";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "dnsmasq_exporter";
     rev = "v${version}";
-    hash = "sha256-2sOOJWEEseWwozIyZ7oes400rBjlxIrOOtkP3rSNFXo=";
+    hash = "sha256-XWdy1QWRV6IpmkAiO8mcxyGRhAc4CrSBClxU3sESaSw=";
   };
 
-  vendorHash = "sha256-oD68TCNJKwjY3iwE/pUosMIMGOhsWj9cHC/+hq3xxI4=";
+  vendorHash = "sha256-+yipLENRfKods3lTcbyCcoZdQ8KzuQ+Ae+LaeVH6YvQ=";
 
   doCheck = false;
 

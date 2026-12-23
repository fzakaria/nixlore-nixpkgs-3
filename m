From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysdig-cli-scanner: 1.34.0 -> 1.35.0
Date: Wed, 23 Dec 2026 05:44:12 +0000
Message-ID: <606284.patch.976086be2f5a@nixpkgs.nixlore.dev>
In-Reply-To: <606284@nixpkgs.nixlore.dev>
References: <606284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606284/commits/976086be2f5a1762a67e4fed4c0a5b32251adedf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sysdig-cli-scanner.versions.nix            | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix b/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
index b0c8e78cd6bd..01284bbb0b7b 100644
--- a/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
+++ b/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
@@ -1,23 +1,23 @@
 {
-  version = "1.34.0";
+  version = "1.35.0";
 
   x86_64-linux = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.34.0/linux/amd64/sysdig-cli-scanner";
-    hash = "sha256-FU1AWpznowkra93cu7cSFU84GsDpYherQmJRaZPBTkI=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.35.0/linux/amd64/sysdig-cli-scanner";
+    hash = "sha256-FvApDW6eo6sqyP1G+5ReHkBE6S3MbovhiC0AV+IWv4I=";
   };
 
   aarch64-linux = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.34.0/linux/arm64/sysdig-cli-scanner";
-    hash = "sha256-HedVrcGTkQd3sjtVCa5FPvogMnOmXFhlRZVUqqC8WiE=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.35.0/linux/arm64/sysdig-cli-scanner";
+    hash = "sha256-XSmrup/33u4qTbbcYAzVfIwcNl7RGDEbhJfsu9jCn8M=";
   };
 
   x86_64-darwin = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.34.0/darwin/amd64/sysdig-cli-scanner";
-    hash = "sha256-7kYZ+R/bd7WTAdcMDiAyRjATKd1x7G/Z4KwXQT3+EVE=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.35.0/darwin/amd64/sysdig-cli-scanner";
+    hash = "sha256-h7XmRK0361M7RcppjZ+GYmrg+5qL6Qo7QZ9LocnJWuY=";
   };
 
   aarch64-darwin = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.34.0/darwin/arm64/sysdig-cli-scanner";
-    hash = "sha256-FeazyFrHRDj9oYIO2MoVQQt5yc0yG616GKXx9NtVnhU=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.35.0/darwin/arm64/sysdig-cli-scanner";
+    hash = "sha256-FS69KZI5sp549GblyVCtr/r+MVL48TKYdo7zHsesmr4=";
   };
 }

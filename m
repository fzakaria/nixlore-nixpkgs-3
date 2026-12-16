From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] sysdig-cli-scanner: 1.33.0 -> 1.34.0
Date: Wed, 16 Dec 2026 13:14:03 +0000
Message-ID: <603195.patch.1aa9ec8be9ad@nixpkgs.nixlore.dev>
In-Reply-To: <603195@nixpkgs.nixlore.dev>
References: <603195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603195/commits/1aa9ec8be9ad0b3e76c853578dc3b1a3ea40d97a
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sysdig-cli-scanner.versions.nix            | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix b/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
index 5c2ccb5d669a..b0c8e78cd6bd 100644
--- a/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
+++ b/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
@@ -1,23 +1,23 @@
 {
-  version = "1.33.0";
+  version = "1.34.0";
 
   x86_64-linux = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.33.0/linux/amd64/sysdig-cli-scanner";
-    hash = "sha256-Ue2TeHnUB0ZWZpw1Fi/t2x0ndzVQJZuE0ZLJd35xUWk=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.34.0/linux/amd64/sysdig-cli-scanner";
+    hash = "sha256-FU1AWpznowkra93cu7cSFU84GsDpYherQmJRaZPBTkI=";
   };
 
   aarch64-linux = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.33.0/linux/arm64/sysdig-cli-scanner";
-    hash = "sha256-w1jnvwq91VV+gGjv31WJEzQqdABl6M3QiYdZVdEqArc=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.34.0/linux/arm64/sysdig-cli-scanner";
+    hash = "sha256-HedVrcGTkQd3sjtVCa5FPvogMnOmXFhlRZVUqqC8WiE=";
   };
 
   x86_64-darwin = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.33.0/darwin/amd64/sysdig-cli-scanner";
-    hash = "sha256-QiX8MTvFyXlcB9ly2JL28UL3FsR6o84UE8VohjNUw9M=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.34.0/darwin/amd64/sysdig-cli-scanner";
+    hash = "sha256-7kYZ+R/bd7WTAdcMDiAyRjATKd1x7G/Z4KwXQT3+EVE=";
   };
 
   aarch64-darwin = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.33.0/darwin/arm64/sysdig-cli-scanner";
-    hash = "sha256-/8hkh7Wbo2k7nv0NjZs4JwSCiathnFbFeZcaz4DDowc=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.34.0/darwin/arm64/sysdig-cli-scanner";
+    hash = "sha256-FeazyFrHRDj9oYIO2MoVQQt5yc0yG616GKXx9NtVnhU=";
   };
 }

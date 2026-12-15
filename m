From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtrack-cli: 1.1.0 -> 1.2.0
Date: Tue, 15 Dec 2026 12:36:04 +0000
Message-ID: <602750.patch.27dd62526c30@nixpkgs.nixlore.dev>
In-Reply-To: <602750@nixpkgs.nixlore.dev>
References: <602750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602750/commits/27dd62526c30b0ee3ff60b2b2ef21ce8153253dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youtrack-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/youtrack-cli/package.nix b/pkgs/by-name/yo/youtrack-cli/package.nix
index 1ea98fb2581d..09b291a1a3fd 100644
--- a/pkgs/by-name/yo/youtrack-cli/package.nix
+++ b/pkgs/by-name/yo/youtrack-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "youtrack-cli";
-  version = "1.1.0";
+  version = "1.2.0";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "JetBrains";
     repo = "youtrack-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cYQUcqtE0T9vW0yUJFMI5oBSTvaXBZ6VYwiJ0Xv7ejc=";
+    hash = "sha256-ZTtUyz/RSAof7/tQMnmEbEcupL1ljKNje5egxkdHcn4=";
   };
 
   vendorHash = "sha256-EcJdmXym4wtmx+CKGJ3MOgH7ohHm57seENLMIR/KzjY=";

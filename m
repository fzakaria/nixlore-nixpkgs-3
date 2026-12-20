From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usacloud: 1.22.12 -> 1.22.13
Date: Sun, 20 Dec 2026 01:34:52 +0000
Message-ID: <604892.patch.09c75b61a70f@nixpkgs.nixlore.dev>
In-Reply-To: <604892@nixpkgs.nixlore.dev>
References: <604892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604892/commits/09c75b61a70f67dd277b84f861f21013fd22eed9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usacloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usacloud/package.nix b/pkgs/by-name/us/usacloud/package.nix
index 5956c6555ddf..8089bc6090de 100644
--- a/pkgs/by-name/us/usacloud/package.nix
+++ b/pkgs/by-name/us/usacloud/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "usacloud";
-  version = "1.22.12";
+  version = "1.22.13";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "sacloud";
     repo = "usacloud";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CiP0KhFfCZJZ8ueuePBqcK4V8Gm0i+PQZXJ9TzyB6d4=";
+    hash = "sha256-NfOc/VJ4AgcQO8L9LK6P8MUY0V9UU/zfmB+t07ql2wM=";
   };
 
-  vendorHash = "sha256-H+SgpbuIjeAhvH4WBqMTWe+C3pucHzZW6+vJp3Dp9hg=";
+  vendorHash = "sha256-6BmnRMUpW1jgj5ILMQysp9qwiSQEW3t8CblKwb0PdZc=";
 
   ldflags = [
     "-s"

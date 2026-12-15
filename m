From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runpodctl: 3.1.2 -> 3.2.0
Date: Tue, 15 Dec 2026 05:49:59 +0000
Message-ID: <602642.patch.e6ff84b3ea61@nixpkgs.nixlore.dev>
In-Reply-To: <602642@nixpkgs.nixlore.dev>
References: <602642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602642/commits/e6ff84b3ea61000d621b866515c0741873585fb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runpodctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runpodctl/package.nix b/pkgs/by-name/ru/runpodctl/package.nix
index 8820b0006925..c5176f103244 100644
--- a/pkgs/by-name/ru/runpodctl/package.nix
+++ b/pkgs/by-name/ru/runpodctl/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "runpodctl";
-  version = "3.1.2";
+  version = "3.2.0";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "runpod";
     repo = "runpodctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fcr3211JljkGWJ7dJTnScdyy3hWsk2Ob7gcgDDXqXXI=";
+    hash = "sha256-BoynS5VZa8BJB9tMFWsXyi39pmEA3gvYzvsQq6OGjws=";
   };
 
-  vendorHash = "sha256-M7eyEoE9FAGZvHvIwrvVYyDCcyYxnn7bWBTOBDRl7aU=";
+  vendorHash = "sha256-ohQ7CkslLkYv6JgyskvY8iLG5hkXsqZcpr0dPFWdhbg=";
 
   ldflags = [
     "-s"

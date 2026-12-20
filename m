From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hysteria: 2.14.0 -> 2.14.1
Date: Sun, 20 Dec 2026 01:56:07 +0000
Message-ID: <604902.patch.9f7ac737b61f@nixpkgs.nixlore.dev>
In-Reply-To: <604902@nixpkgs.nixlore.dev>
References: <604902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604902/commits/9f7ac737b61f80490f904d9d3758cfbc07da1330
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hysteria/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hysteria/package.nix b/pkgs/by-name/hy/hysteria/package.nix
index 89d852a013dc..69bcb9ee1ece 100644
--- a/pkgs/by-name/hy/hysteria/package.nix
+++ b/pkgs/by-name/hy/hysteria/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "hysteria";
-  version = "2.14.0";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "HyNetworks";
     repo = "hysteria";
     rev = "app/v${finalAttrs.version}";
-    hash = "sha256-3kT55U5nok+o7a6zbrRwTfQS1QwQsXIyyv4hQko6Wi0=";
+    hash = "sha256-qsVYWf8yZvASLbid37Gw5IT7jyIctNC9q1xZHr2PYiE=";
   };
 
-  vendorHash = "sha256-j/2eOgbFwMdFMwL43OsfX5Yj5zk5VebrwiTquTmcFNI=";
+  vendorHash = "sha256-JZyBaXuZ7ial8RpYIJ7b15Pdc3YPjgQ6s9POT5AEXkE=";
   proxyVendor = true;
 
   ldflags =

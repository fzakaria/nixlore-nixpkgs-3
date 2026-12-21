From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] func: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:28:30 +0000
Message-ID: <605535.patch.915ff4e5c1dc@nixpkgs.nixlore.dev>
In-Reply-To: <605535@nixpkgs.nixlore.dev>
References: <605535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605535/commits/915ff4e5c1dc8cc5040dd5edbbfa0bd45da8933b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fu/func/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fu/func/package.nix b/pkgs/by-name/fu/func/package.nix
index 8bbbd2f9dd96..60629f8db889 100644
--- a/pkgs/by-name/fu/func/package.nix
+++ b/pkgs/by-name/fu/func/package.nix
@@ -20,6 +20,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-F/TQ1QwfQfum1DOY2xrzpTlm7jvuJQUjtBLY6pZfTh8=";
+  __structuredAttrs = true;
 
   subPackages = [ "cmd/func" ];
 

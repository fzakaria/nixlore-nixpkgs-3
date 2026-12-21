From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ipinfo: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:37:47 +0000
Message-ID: <605542.patch.24db71eddf51@nixpkgs.nixlore.dev>
In-Reply-To: <605542@nixpkgs.nixlore.dev>
References: <605542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605542/commits/24db71eddf51f5de420970168817680f78443935
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ip/ipinfo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ip/ipinfo/package.nix b/pkgs/by-name/ip/ipinfo/package.nix
index 366108f405de..4077a2a77826 100644
--- a/pkgs/by-name/ip/ipinfo/package.nix
+++ b/pkgs/by-name/ip/ipinfo/package.nix
@@ -17,6 +17,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = null;
+  __structuredAttrs = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 

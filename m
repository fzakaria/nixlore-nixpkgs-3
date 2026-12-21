From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cryptoscan: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:37:45 +0000
Message-ID: <605542.patch.3492b4c10dbd@nixpkgs.nixlore.dev>
In-Reply-To: <605542@nixpkgs.nixlore.dev>
References: <605542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605542/commits/3492b4c10dbd43ff782dc68088d7c49cbc84389e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/cr/cryptoscan/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/cryptoscan/package.nix b/pkgs/by-name/cr/cryptoscan/package.nix
index 5e998862a908..e30fef778b48 100644
--- a/pkgs/by-name/cr/cryptoscan/package.nix
+++ b/pkgs/by-name/cr/cryptoscan/package.nix
@@ -17,6 +17,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-komX1AmHt2NoF1x6xsNa2RFkfVzOXfYEMPhT0zwMxjw=";
+  __structuredAttrs = true;
 
   ldflags = [
     "-s"

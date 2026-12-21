From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] cmctl: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:28:24 +0000
Message-ID: <605535.patch.fcfed735fc17@nixpkgs.nixlore.dev>
In-Reply-To: <605535@nixpkgs.nixlore.dev>
References: <605535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605535/commits/fcfed735fc17f23f3dcc96e18578f775ff7845cc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/cm/cmctl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
index 40623b308107..56bebc10dea3 100644
--- a/pkgs/by-name/cm/cmctl/package.nix
+++ b/pkgs/by-name/cm/cmctl/package.nix
@@ -19,6 +19,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-wwNMjqPBLxs7A1/qmk8kuJy/hKHiGc6+IamMLvECqE0=";
+  __structuredAttrs = true;
 
   ldflags = [
     "-s"

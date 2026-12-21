From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] az-pim-cli: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:28:20 +0000
Message-ID: <605535.patch.7a028ed12007@nixpkgs.nixlore.dev>
In-Reply-To: <605535@nixpkgs.nixlore.dev>
References: <605535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605535/commits/7a028ed120070ef8e43b2520a186f12623dfad34
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/az/az-pim-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
index c094530e5fd3..877a533b9ac3 100644
--- a/pkgs/by-name/az/az-pim-cli/package.nix
+++ b/pkgs/by-name/az/az-pim-cli/package.nix
@@ -25,6 +25,7 @@ buildGoModule (finalAttrs: {
   ];
 
   vendorHash = "sha256-+CV4Cbpgcp9zjBo9f8UjrOvp7hrEUS+r+lGVJ/uGdes=";
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     installShellFiles

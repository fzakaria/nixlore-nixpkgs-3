From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] authz0: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:37:44 +0000
Message-ID: <605542.patch.5f6b5c03f3b5@nixpkgs.nixlore.dev>
In-Reply-To: <605542@nixpkgs.nixlore.dev>
References: <605542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605542/commits/5f6b5c03f3b5cc6131bbf0b18d4aa08de00c1bbb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/au/authz0/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/authz0/package.nix b/pkgs/by-name/au/authz0/package.nix
index 0234a5bedb1f..1443dba4f9f9 100644
--- a/pkgs/by-name/au/authz0/package.nix
+++ b/pkgs/by-name/au/authz0/package.nix
@@ -16,6 +16,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-ARPrArvCgxLdCaiUdJyjB/9GbbldnMXwFbyYubbsqxc=";
+  __structuredAttrs = true;
 
   meta = {
     description = "Automated authorization test tool";

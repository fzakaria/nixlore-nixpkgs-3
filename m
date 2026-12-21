From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] glasskube: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:28:31 +0000
Message-ID: <605535.patch.1d6c4eb36a75@nixpkgs.nixlore.dev>
In-Reply-To: <605535@nixpkgs.nixlore.dev>
References: <605535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605535/commits/1d6c4eb36a75de7575f15740b5e18317656ce9a1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gl/glasskube/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gl/glasskube/package.nix b/pkgs/by-name/gl/glasskube/package.nix
index 4b93c58d64b2..b432348bb84c 100644
--- a/pkgs/by-name/gl/glasskube/package.nix
+++ b/pkgs/by-name/gl/glasskube/package.nix
@@ -45,6 +45,7 @@ buildGoModule rec {
   src = gitSrc;
 
   vendorHash = "sha256-0cTW01f9yputdqLvpfISaS50Jeolh12OTP+NjsgXncA=";
+  __structuredAttrs = true;
 
   env.CGO_ENABLED = 0;
 

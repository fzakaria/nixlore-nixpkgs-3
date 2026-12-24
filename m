From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedify: add meta.changelog
Date: Thu, 24 Dec 2026 20:11:22 +0000
Message-ID: <607015.patch.f3565a9bea99@nixpkgs.nixlore.dev>
In-Reply-To: <607015@nixpkgs.nixlore.dev>
References: <607015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607015/commits/f3565a9bea99ee7adacbdd3e5c31cafdb8064d18
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that r-ryantm bot PRs like #607000 will link it for faster review.
---
 pkgs/by-name/sp/speedify/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
index a0cde1a4d824..ce30bfec0268 100644
--- a/pkgs/by-name/sp/speedify/package.nix
+++ b/pkgs/by-name/sp/speedify/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://speedify.com/";
+    changelog = "https://speedify.com/category/blog/release-notes/";
     description = "Use multiple internet connections in parallel";
     longDescription = ''
       Combine multiple internet connections (Wi-Fi, 4G, 5G, Ethernet, Starlink, Satellite, and more)

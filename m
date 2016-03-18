From: "Ryan Scheel" <Ryan.havvy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove dead link
Date: Fri, 18 Mar 2016 09:32:38 +0000
Message-ID: <14009.patch.d1e471dbaf66@nixpkgs.nixlore.dev>
In-Reply-To: <14009@nixpkgs.nixlore.dev>
References: <14009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14009/commits/d1e471dbaf6696762c50f9fa96ee99dfebe29119
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link being pointed to belongs to a domain that no longer exists. Just a bunch of spam there now.
---
 pkgs/development/web/nodejs/v5.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/v5.nix b/pkgs/development/web/nodejs/v5.nix
index 6e9b0bbf49ee..e857e93a09a9 100644
--- a/pkgs/development/web/nodejs/v5.nix
+++ b/pkgs/development/web/nodejs/v5.nix
@@ -3,7 +3,6 @@
 }:
 
 # nodejs 5.0.0 can't be built on armv5tel. Armv6 with FPU, minimum I think.
-# Related post: http://zo0ok.com/techfindings/archives/1820
 assert stdenv.system != "armv5tel-linux";
 
 let

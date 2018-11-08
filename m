From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] sqitch-pg: add license
Date: Thu, 08 Nov 2018 20:06:45 +0000
Message-ID: <49937.patch.7a2e6cf6a0ae@nixpkgs.nixlore.dev>
In-Reply-To: <49937@nixpkgs.nixlore.dev>
References: <49937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49937/commits/7a2e6cf6a0aebfb2e96f3e7d8439d1e9be8ea1ab
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inherit from AppSqitch
---
 pkgs/development/tools/misc/sqitch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/sqitch/default.nix b/pkgs/development/tools/misc/sqitch/default.nix
index 8328433a823f..a077367622eb 100644
--- a/pkgs/development/tools/misc/sqitch/default.nix
+++ b/pkgs/development/tools/misc/sqitch/default.nix
@@ -23,5 +23,6 @@ stdenv.mkDerivation {
 
   meta = {
     platforms = stdenv.lib.platforms.unix;
+    inherit (sqitchModule.meta) license;
   };
 }

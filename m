From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] phpExtensions.redis: 6.3.0 -> 6.4.0
Date: Fri, 01 Jan 2027 09:52:03 +0000
Message-ID: <610097.patch.7073988705b6@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/7073988705b65e851f7c091862b0cf91387a2b1a
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30c23eb0fbaec74b08dd94457617ec9abd9137c7)
---
 pkgs/development/php-packages/redis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/redis/default.nix b/pkgs/development/php-packages/redis/default.nix
index 901a8ea0b853..88251ff689f8 100644
--- a/pkgs/development/php-packages/redis/default.nix
+++ b/pkgs/development/php-packages/redis/default.nix
@@ -7,13 +7,13 @@
 
 buildPecl (finalAttrs: {
   pname = "redis";
-  version = "6.3.0";
+  version = "6.4.0";
 
   src = fetchFromGitHub {
     repo = "phpredis";
     owner = "phpredis";
     tag = finalAttrs.version;
-    hash = "sha256-mdphyUG4OUc1PBEA5Ub1X9afFDMJ5+HoXH4WnmeAKpE=";
+    hash = "sha256-ctqhD9/lRXic8VW67M2YQ9GpMMW+kCUV3+hckRFmvhY=";
   };
 
   internalDeps = with php.extensions; [ session ];

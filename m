From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.swoole: 6.3.1 -> 6.3.2
Date: Sat, 19 Dec 2026 14:45:33 +0000
Message-ID: <604685.patch.ab4d4bfade9b@nixpkgs.nixlore.dev>
In-Reply-To: <604685@nixpkgs.nixlore.dev>
References: <604685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604685/commits/ab4d4bfade9b8ed45c89ab1595acc3703605101e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/swoole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/swoole/default.nix b/pkgs/development/php-packages/swoole/default.nix
index 3cf73d312e19..7698ffea8c93 100644
--- a/pkgs/development/php-packages/swoole/default.nix
+++ b/pkgs/development/php-packages/swoole/default.nix
@@ -12,13 +12,13 @@
 
 buildPecl (finalAttrs: {
   pname = "swoole";
-  version = "6.3.1";
+  version = "6.3.2";
 
   src = fetchFromGitHub {
     owner = "swoole";
     repo = "swoole-src";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JJHWlnsTFmhu4FTFYSB6FeD6yAmpdxG0pBenfJpQSs0=";
+    hash = "sha256-i2TMtDssGAOC0mwaZRXYmgZgY3Jke4us8D6uWGbgKrU=";
   };
 
   nativeBuildInputs = [ pkg-config ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.swoole: 6.3.2 -> 6.3.3
Date: Thu, 31 Dec 2026 23:04:05 +0000
Message-ID: <609977.patch.a650a9673e3b@nixpkgs.nixlore.dev>
In-Reply-To: <609977@nixpkgs.nixlore.dev>
References: <609977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609977/commits/a650a9673e3b89e185690cbe2afd22f0ba96bd34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/swoole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/swoole/default.nix b/pkgs/development/php-packages/swoole/default.nix
index 7698ffea8c93..dbe543c94193 100644
--- a/pkgs/development/php-packages/swoole/default.nix
+++ b/pkgs/development/php-packages/swoole/default.nix
@@ -12,13 +12,13 @@
 
 buildPecl (finalAttrs: {
   pname = "swoole";
-  version = "6.3.2";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "swoole";
     repo = "swoole-src";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i2TMtDssGAOC0mwaZRXYmgZgY3Jke4us8D6uWGbgKrU=";
+    hash = "sha256-FZtF6bma/laAKDJxXAcEbwNRfy79xIU+5H+KzmOIokE=";
   };
 
   nativeBuildInputs = [ pkg-config ];

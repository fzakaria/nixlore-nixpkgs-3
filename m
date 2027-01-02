From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.mailparse: 3.2.2 -> 3.2.3
Date: Sat, 02 Jan 2027 14:16:51 +0000
Message-ID: <610638.patch.a37850b8767c@nixpkgs.nixlore.dev>
In-Reply-To: <610638@nixpkgs.nixlore.dev>
References: <610638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610638/commits/a37850b8767c9c2fe4964086f328f08ac012a66f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/mailparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/mailparse/default.nix b/pkgs/development/php-packages/mailparse/default.nix
index 6d0fcbc2bb1c..34b1384c8dbe 100644
--- a/pkgs/development/php-packages/mailparse/default.nix
+++ b/pkgs/development/php-packages/mailparse/default.nix
@@ -7,8 +7,8 @@
 buildPecl {
   pname = "mailparse";
 
-  version = "3.2.2";
-  hash = "sha256-PXIZQj5y4BvFJbKzMHck6/WCCrpkKhIsvUh29QwdsHM=";
+  version = "3.2.3";
+  hash = "sha256-q9QmTOpxxsPPMX8wQVdg52SFQtRACHUoEFxTxBwJZ5s=";
 
   internalDeps = [ php.extensions.mbstring ];
   postConfigure = ''

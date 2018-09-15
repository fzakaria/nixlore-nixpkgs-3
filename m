From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php70: 7.0.31 -> 7.0.32
Date: Sat, 15 Sep 2018 19:52:52 +0000
Message-ID: <46717.patch.bcd2edae3910@nixpkgs.nixlore.dev>
In-Reply-To: <46717@nixpkgs.nixlore.dev>
References: <46717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46717/commits/bcd2edae39101275a263fe2326cc5afbf5173993
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: http://php.net/ChangeLog-7.php#7.0.32
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 7a213766156d..ebed1e4cfe5b 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -343,8 +343,8 @@ in {
   };
 
   php70 = generic {
-    version = "7.0.31";
-    sha256 = "14bb230qip62cn7k6hvgr18kxj76zvl735fkg6hpkrnnrqzdg2vy";
+    version = "7.0.32";
+    sha256 = "1qcjch3293h3fwci767x9rih3nrvz02rhn33hvx8l5q8kk7xis2n";
   };
 
   php71 = generic {

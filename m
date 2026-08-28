From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] burpsuite: 2026.10.1 -> 2026.12.4
Date: Fri, 28 Aug 2026 20:54:28 +0000
Message-ID: <557507.patch.2ad75f93e336@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/2ad75f93e336e98127faaf228adf024cb3e15be1
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205428.2qwsIlwadthG1pGujEOdkp23cXPagZXigzXe5WX4rQE@z>

---
 pkgs/by-name/bu/burpsuite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index db0d8e706afc..8c05643bfcc1 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -17,7 +17,7 @@ assert lib.assertMsg (
 
 let
   pname = "burpsuite";
-  version = "2026.10.1";
+  version = "2026.12.4";
 
   src = fetchurl {
     name = "burpsuite.jar";
@@ -26,7 +26,7 @@ let
       "https://portswigger.net/burp/releases/download?product=desktop&version=${version}&type=Jar"
       "https://web.archive.org/web/https://portswigger.net/burp/releases/download?product=desktop&version=${version}&type=Jar"
     ];
-    hash = "sha256-6KsIZTexZDuRygnS/CpsPgiouuDIUoB5fFyex2UGw8U=";
+    hash = "sha256-UshWIWWyMyIJLB5nCWajQvQw6BMe7IEb+QzXBTDayHw=";
   };
 
   description = "Integrated platform for performing security testing of web applications";

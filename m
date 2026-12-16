From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: 2026.10.1 -> 2026.12.3
Date: Wed, 16 Dec 2026 07:36:51 +0000
Message-ID: <603095.patch.7280ed3f63f1@nixpkgs.nixlore.dev>
In-Reply-To: <603095@nixpkgs.nixlore.dev>
References: <603095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603095/commits/7280ed3f63f1687f9ac03953c75ece650c4456a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index db0d8e706afc..f289437d7eb7 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -17,7 +17,7 @@ assert lib.assertMsg (
 
 let
   pname = "burpsuite";
-  version = "2026.10.1";
+  version = "2026.12.3";
 
   src = fetchurl {
     name = "burpsuite.jar";
@@ -26,7 +26,7 @@ let
       "https://portswigger.net/burp/releases/download?product=desktop&version=${version}&type=Jar"
       "https://web.archive.org/web/https://portswigger.net/burp/releases/download?product=desktop&version=${version}&type=Jar"
     ];
-    hash = "sha256-6KsIZTexZDuRygnS/CpsPgiouuDIUoB5fFyex2UGw8U=";
+    hash = "sha256-RVUNCDySY4RCgy6uMB8Hz5YGfwOs0sz+WEHJam6xMug=";
   };
 
   description = "Integrated platform for performing security testing of web applications";

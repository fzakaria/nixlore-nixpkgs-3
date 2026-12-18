From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat10: 10.1.62 -> 10.1.63
Date: Fri, 18 Dec 2026 11:21:55 +0000
Message-ID: <604164.patch.87c706c7826f@nixpkgs.nixlore.dev>
In-Reply-To: <604164@nixpkgs.nixlore.dev>
References: <604164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604164/commits/87c706c7826f403cd8ff16ccdceae5e5d9b36a1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218112155.NQtvucERAY57lOZawPeHvqvYT8_0kLjHsxShzfKMjyM@z>

---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index b731b7561c7b..92a6f4a483ab 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -72,8 +72,8 @@ in
   };
 
   tomcat10 = common {
-    version = "10.1.62";
-    hash = "sha256-xZdXFdIskJ6+8JNGaWI8QEQU9m81pARc0Au2+Z5Fbs8=";
+    version = "10.1.63";
+    hash = "sha256-NnIpihOkrjLqBgjPkKVw4e4bcwE5WvCIF43FyROD1yo=";
   };
 
   tomcat11 = common {

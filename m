From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat: 11.0.29 -> 11.0.30
Date: Tue, 15 Dec 2026 22:06:48 +0000
Message-ID: <602974.patch.40f2a7c19233@nixpkgs.nixlore.dev>
In-Reply-To: <602974@nixpkgs.nixlore.dev>
References: <602974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602974/commits/40f2a7c1923395a7800c137eefb33d092f05430e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index 7f0345307787..6a5ebac126b0 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -77,7 +77,7 @@ in
   };
 
   tomcat11 = common {
-    version = "11.0.29";
-    hash = "sha256-In3SK7Z7zElDHOT1PM4jDuZYWb9QHaraKTx5SpyecvM=";
+    version = "11.0.30";
+    hash = "sha256-JU/+kPvyROq1GQujNTbAgEWu1BZcUY3SX9hetxr21IY=";
   };
 }

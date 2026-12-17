From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] php86: 8.6.0 -> 8.6.1
Date: Thu, 17 Dec 2026 14:31:07 +0000
Message-ID: <603790.patch.21675382bacf@nixpkgs.nixlore.dev>
In-Reply-To: <603790@nixpkgs.nixlore.dev>
References: <603790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603790/commits/21675382bacf19c877ef6ac69447bfa1cc07da19
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 98581652d04a..d9a976b81362 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -90,7 +90,7 @@ in
     hash = "sha256-WUYwOQMRtaVBTBCXYpDBx8zInf1lJ+qMqSh7ZkMJPFU=";
   };
   php86 = mkPhp {
-    version = "8.6.0";
-    hash = "sha256-niM+OJmaifNRozrmpydtHK9a3cuhHgnju+Oo0l9BH/E=";
+    version = "8.6.1";
+    hash = "sha256-hS0O+YWhrslcicaL6cGgn3wNH4fxMFmEwEQdOgmLKAg=";
   };
 }

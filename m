From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] php85: 8.5.13 -> 8.5.14
Date: Thu, 17 Dec 2026 14:31:06 +0000
Message-ID: <603790.patch.efb1839ddfd6@nixpkgs.nixlore.dev>
In-Reply-To: <603790@nixpkgs.nixlore.dev>
References: <603790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603790/commits/efb1839ddfd650ee19c38d2fda67521227642cf2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index b59dc8b6c247..98581652d04a 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -86,8 +86,8 @@ in
     hash = "sha256-eJUQUG+RV7Z8hIyfFnTXL8/LNK7egOGGYNM2aeTa+fc=";
   };
   php85 = mkPhp {
-    version = "8.5.13";
-    hash = "sha256-R9UMNgFnhKSnHwGc17+inDHkvg3iLT+gYJWygKYpni8=";
+    version = "8.5.14";
+    hash = "sha256-WUYwOQMRtaVBTBCXYpDBx8zInf1lJ+qMqSh7ZkMJPFU=";
   };
   php86 = mkPhp {
     version = "8.6.0";

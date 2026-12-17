From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] php84: 8.4.28 -> 8.4.29
Date: Thu, 17 Dec 2026 14:31:05 +0000
Message-ID: <603790.patch.f7a47a279277@nixpkgs.nixlore.dev>
In-Reply-To: <603790@nixpkgs.nixlore.dev>
References: <603790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603790/commits/f7a47a279277618826da636979f42cc7bcfe244c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index a78226d3a4be..b59dc8b6c247 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -82,8 +82,8 @@ in
     hash = "sha256-wIU8RNzY6SrEfLqQg72FQ97nVyVtNf/ZB4HwC/QoNcc=";
   };
   php84 = mkPhp {
-    version = "8.4.28";
-    hash = "sha256-sjqhvlt0YprWJP0BNlwOTfbYh4RzmD8zc0lDPvNJwfc=";
+    version = "8.4.29";
+    hash = "sha256-eJUQUG+RV7Z8hIyfFnTXL8/LNK7egOGGYNM2aeTa+fc=";
   };
   php85 = mkPhp {
     version = "8.5.13";

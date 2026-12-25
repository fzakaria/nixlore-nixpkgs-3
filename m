From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redis: 8.2.0 -> 8.2.1
Date: Fri, 25 Dec 2026 20:58:31 +0000
Message-ID: <607393.patch.151434513c24@nixpkgs.nixlore.dev>
In-Reply-To: <607393@nixpkgs.nixlore.dev>
References: <607393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607393/commits/151434513c24fd2e3b5932332dd3835449f1cc76
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/redis/redis-py/compare/v8.2.0...v8.2.1

Changelog: https://github.com/redis/redis-py/releases/tag/v8.2.1
---
 pkgs/development/python-modules/redis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redis/default.nix b/pkgs/development/python-modules/redis/default.nix
index 969e8cb87ef1..608b23e3a268 100644
--- a/pkgs/development/python-modules/redis/default.nix
+++ b/pkgs/development/python-modules/redis/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redis";
-  version = "8.2.0";
+  version = "8.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ewB5lI8Db6voz4AQmatsYRtUcdba4q27MBNU9uEFeXg=";
+    hash = "sha256-HbKw9KUdzarUxTt+YMYxNuYB2h6flz3Pa1jWhqmMi7w=";
   };
 
   build-system = [ hatchling ];

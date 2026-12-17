From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meilisearch: 0.43.0 -> 0.43.2
Date: Thu, 17 Dec 2026 09:17:52 +0000
Message-ID: <603603.patch.992934134811@nixpkgs.nixlore.dev>
In-Reply-To: <603603@nixpkgs.nixlore.dev>
References: <603603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603603/commits/9929341348115736d72ce9b09b0af93334ca28c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meilisearch/meilisearch-python/compare/v0.43.0...v0.43.2

Changelog: https://github.com/meilisearch/meilisearch-python/releases/tag/v0.43.2
---
 pkgs/development/python-modules/meilisearch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meilisearch/default.nix b/pkgs/development/python-modules/meilisearch/default.nix
index 2c1a70b9ceb9..ac6df6759359 100644
--- a/pkgs/development/python-modules/meilisearch/default.nix
+++ b/pkgs/development/python-modules/meilisearch/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "meilisearch";
-  version = "0.43.0";
+  version = "0.43.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meilisearch";
     repo = "meilisearch-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MacgsQTBajb7bjzxnhc4naxncW/3XAI0EWniLf9KeJI=";
+    hash = "sha256-f7Y2TyqpuTWhlM2UGygQkbZudWgGW2dXeF4IDRPGYxs=";
   };
 
   build-system = [ setuptools ];

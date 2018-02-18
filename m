From: "Suvash Thapaliya" <suvash@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker_compose : 1.18.0 -> 1.19.0
Date: Sun, 18 Feb 2018 17:13:32 +0000
Message-ID: <35128.patch.f27ade62bd41@nixpkgs.nixlore.dev>
In-Reply-To: <35128@nixpkgs.nixlore.dev>
References: <35128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35128/commits/f27ade62bd4143e2523b0c8458dc6d77eeda4423
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Docker Compose to the latest version released. Various bugfixes
and updates as specified at
https://github.com/docker/compose/releases/tag/1.19.0
---
 pkgs/development/python-modules/docker_compose/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docker_compose/default.nix b/pkgs/development/python-modules/docker_compose/default.nix
index e6be57c8b52d..9cf4f543e7cc 100644
--- a/pkgs/development/python-modules/docker_compose/default.nix
+++ b/pkgs/development/python-modules/docker_compose/default.nix
@@ -6,12 +6,12 @@
 , enum34, functools32,
 }:
 buildPythonApplication rec {
-  version = "1.18.0";
+  version = "1.19.0";
   pname = "docker-compose";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2930cbfe2685018fbb75377600ab6288861d9955717b3f14212f63950351d379";
+    sha256 = "02zgbwf0ffiazswhyangdfhnxia2i43a40rbi67sz2nqnzjf09zj";
   };
 
   # lots of networking and other fails

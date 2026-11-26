From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.langchain-fireworks: 1.7.3 -> 1.8.0
Date: Thu, 26 Nov 2026 14:40:41 +0000
Message-ID: <593662.patch.50472c78ec17@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/50472c78ec1756a468aac21870ce8a4037dc4bca
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144041.MAlgTCE9yEEHy-ic4ngPzeebQ6L_jNNIPzHkREJ6mHI@z>

---
 .../python-modules/langchain-fireworks/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index cc7e0610a3df..05d6d34b44df 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-fireworks";
-  version = "1.7.3";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-fireworks==${finalAttrs.version}";
-    hash = "sha256-ylAEmkwQ89xFhDyBnGrKJoYAhiZydQgJD3iVpadsOWU=";
+    hash = "sha256-HdvLQHazyvh9E0EGnX6GPAVFTiW6FDpsRQO7fTqc3ZE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/fireworks";

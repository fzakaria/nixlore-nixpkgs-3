From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.circuitbreaker: 2.2.0 -> 2.3.0
Date: Thu, 24 Dec 2026 08:19:00 +0000
Message-ID: <606813.patch.73cccac0e0ff@nixpkgs.nixlore.dev>
In-Reply-To: <606813@nixpkgs.nixlore.dev>
References: <606813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606813/commits/73cccac0e0ff0c402c195667bb23d6aca0587be5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/circuitbreaker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/circuitbreaker/default.nix b/pkgs/development/python-modules/circuitbreaker/default.nix
index e3c81d81a8e4..fad0242a0ccc 100644
--- a/pkgs/development/python-modules/circuitbreaker/default.nix
+++ b/pkgs/development/python-modules/circuitbreaker/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "circuitbreaker";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabfuel";
     repo = "circuitbreaker";
     tag = finalAttrs.version;
-    hash = "sha256-HRVgm51EamL/15xJhiaAWJs5R6RTunPxOfC/Io/43Q0=";
+    hash = "sha256-DkX4eRbzX65LF9MK7czjEFvvP9QtRT7Lcm2so64SJ0U=";
   };
 
   build-system = [ setuptools ];

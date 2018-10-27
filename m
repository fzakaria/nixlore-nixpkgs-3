From: =?utf-8?q?Niklas_Th=C3=B6rne?= <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Updated according to review comments.
Date: Sat, 27 Oct 2018 13:58:51 +0000
Message-ID: <49264.patch.f7d9970df59d@nixpkgs.nixlore.dev>
In-Reply-To: <49264@nixpkgs.nixlore.dev>
References: <49264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49264/commits/f7d9970df59dc87859ef2f7cd85d3cdebdd83d51
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cppclean/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/cppclean/default.nix b/pkgs/development/tools/cppclean/default.nix
index 1a4595685114..96fe07a7799a 100644
--- a/pkgs/development/tools/cppclean/default.nix
+++ b/pkgs/development/tools/cppclean/default.nix
@@ -3,7 +3,7 @@
 with python3Packages;
 
 buildPythonApplication rec {
-  name = "cppclean-${version}";
+  name = "cppclean-unstable-${version}";
   version = "2018-05-12";
 
   src = fetchFromGitHub {

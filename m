From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.mypy-boto3-securityhub: 1.45.1 -> 1.45.6
Date: Tue, 22 Dec 2026 16:43:03 +0000
Message-ID: <606026.patch.bfdbfc8fe9bc@nixpkgs.nixlore.dev>
In-Reply-To: <606026@nixpkgs.nixlore.dev>
References: <606026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606026/commits/bfdbfc8fe9bc8433f00c2d856005604e5feac9a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index eb746cf0ae35..c068292b4f82 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1218,8 +1218,8 @@ in
       "sha256-WwVyXmqgvhEHNGhevqaDsNlr94B0RjKBWnfTCu8AY/I=";
 
   mypy-boto3-securityhub =
-    buildMypyBoto3Package "securityhub" "1.45.1"
-      "sha256-8BhpMLMpH6hzAMaDY3cYptJjp/h/W1yUXdZZ+86x9P4=";
+    buildMypyBoto3Package "securityhub" "1.45.6"
+      "sha256-aKJO6z1OFvRHwkWD/F96rr9qICCvjcMVNzBbTTzBxBw=";
 
   mypy-boto3-securitylake =
     buildMypyBoto3Package "securitylake" "1.45.0"

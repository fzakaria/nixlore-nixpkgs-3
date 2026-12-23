From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.mypy-boto3-connect: 1.45.1 -> 1.45.7
Date: Wed, 23 Dec 2026 20:17:24 +0000
Message-ID: <606609.patch.6c482e964216@nixpkgs.nixlore.dev>
In-Reply-To: <606609@nixpkgs.nixlore.dev>
References: <606609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606609/commits/6c482e964216f8f0773a8c02e34aa3b360fa7bd7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b955160a0303..6e0e20bedf96 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-eKsDX1i1XT+zLZwOAgFFTGUdiaKCRDHnvb4IlSRCs78=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.45.1"
-      "sha256-fV6Jrqb5q6dGGhy8tem3+04Q76imATkdQFgLnDMK0Us=";
+    buildMypyBoto3Package "connect" "1.45.7"
+      "sha256-4io47WzM7L3KNN/pVpz1S8WW/R6TCM9LKdF2QasJC0I=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.45.0"

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/41] python3Packages.mypy-boto3-connect: 1.45.0 -> 1.45.1
Date: Fri, 18 Dec 2026 13:53:03 +0000
Message-ID: <604219.patch.d07a2719b61f@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/d07a2719b61f4e2ed2a0f0680c3d6f8a414c510a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 40893b312aad..63c76cb1d96a 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-eKsDX1i1XT+zLZwOAgFFTGUdiaKCRDHnvb4IlSRCs78=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.45.0"
-      "sha256-ONcI51hFBNgWomjuEG0goJV/sJJmc9oPqTBklRCODu0=";
+    buildMypyBoto3Package "connect" "1.45.1"
+      "sha256-fV6Jrqb5q6dGGhy8tem3+04Q76imATkdQFgLnDMK0Us=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.45.0"

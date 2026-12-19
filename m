From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.mypy-boto3-connect: 1.45.0 -> 1.45.1
Date: Sat, 19 Dec 2026 09:39:23 +0000
Message-ID: <604580.patch.d07a2719b61f@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/d07a2719b61f4e2ed2a0f0680c3d6f8a414c510a
X-GitHub-Login: tobim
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

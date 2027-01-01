From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tldextract: use syrupy_5
Date: Fri, 01 Jan 2027 00:19:06 +0000
Message-ID: <609988.patch.42db8d00252f@nixpkgs.nixlore.dev>
In-Reply-To: <609988@nixpkgs.nixlore.dev>
References: <609988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609988/commits/42db8d00252f6a921aba491cf780ca332f1e523b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tldextract/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tldextract/default.nix b/pkgs/development/python-modules/tldextract/default.nix
index 51766a9d5e4e..5b43d2f720cb 100644
--- a/pkgs/development/python-modules/tldextract/default.nix
+++ b/pkgs/development/python-modules/tldextract/default.nix
@@ -12,7 +12,7 @@
   setuptools,
   setuptools-scm,
   sybil,
-  syrupy,
+  syrupy_5,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     responses
     sybil
-    syrupy
+    syrupy_5
   ];
 
   pythonImportsCheck = [ "tldextract" ];

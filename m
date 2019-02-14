From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python: s3transfer: 0.1.13 -> 0.2.0
Date: Thu, 14 Feb 2019 10:35:19 +0000
Message-ID: <55757.patch.c280e83e79ca@nixpkgs.nixlore.dev>
In-Reply-To: <55757@nixpkgs.nixlore.dev>
References: <55757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55757/commits/c280e83e79ca1817824fed0dadf19ca903fb850d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/s3transfer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
index 9b74b9c8ba35..7589d0fce73c 100644
--- a/pkgs/development/python-modules/s3transfer/default.nix
+++ b/pkgs/development/python-modules/s3transfer/default.nix
@@ -14,11 +14,11 @@
 
 buildPythonPackage rec {
   pname = "s3transfer";
-  version = "0.1.13";
+  version = "0.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "90dc18e028989c609146e241ea153250be451e05ecc0c2832565231dacdf59c1";
+    sha256 = "f23d5cb7d862b104401d9021fc82e5fa0e0cf57b7660a1331425aab0c691d021";
   };
 
   foo = 1;

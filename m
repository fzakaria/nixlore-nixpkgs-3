From: "Dario Bertini" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raven: 3.4.1 -> 5.32.0
Date: Thu, 05 Jan 2017 18:12:30 +0000
Message-ID: <21683.patch.4bf85a7df0be@nixpkgs.nixlore.dev>
In-Reply-To: <21683@nixpkgs.nixlore.dev>
References: <21683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21683/commits/4bf85a7df0be8b46a8f73ce5c7721527e222febc
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7855ab2670dc..a75d3c29f9cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9292,11 +9292,11 @@ in {
   };
 
   raven = buildPythonPackage rec {
-    name = "raven-3.4.1";
+    name = "raven-5.32.0";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/r/raven/${name}.tar.gz";
-      sha256 = "c27e40ab3ccf37f30a9f77acb4917370d9341e25abda8e94b9bd48c7127f7d48";
+      sha256 = "0mvllwl8n145n4ygkidbpqrqflqd5nzab3a5wk5g1mnl46zqprhk";
     };
 
     # way too many dependencies to run tests

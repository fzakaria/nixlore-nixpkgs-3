From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] pythonPackages.atomicwrites: 0.1.9 -> 1.1.5
Date: Thu, 05 Apr 2018 10:24:07 +0000
Message-ID: <38456.patch.67b916642da5@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456/commits/67b916642da547c38613ac47af4509f234a2dd30
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7d45b392792e..c6982df62d83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -623,12 +623,12 @@ in {
   };
 
   atomicwrites = buildPythonPackage rec {
-    version = "0.1.9";
+    version = "1.1.5";
     name = "atomicwrites-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/a/atomicwrites/atomicwrites-${version}.tar.gz";
-      sha256 = "08s05h211r07vs66r4din3swrbzb344vli041fihpg34q3lcxpvw";
+      sha256 = "11bm90fwm2avvf4f3ib8g925w7jr4m11vcsinn1bi6ns4bm32214";
     };
 
     meta = {

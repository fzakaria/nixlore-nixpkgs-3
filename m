From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Improve style formatting
Date: Thu, 07 Mar 2019 14:25:03 +0000
Message-ID: <57025.patch.e06824768978@nixpkgs.nixlore.dev>
In-Reply-To: <57025@nixpkgs.nixlore.dev>
References: <57025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57025/commits/e0682476897854506d2ef5beb49c9228adf6165c
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: chreekat <b@chreekat.net>
---
 pkgs/development/python-modules/pyhocon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyhocon/default.nix b/pkgs/development/python-modules/pyhocon/default.nix
index b8af12d1a63c..6add16dda8fc 100644
--- a/pkgs/development/python-modules/pyhocon/default.nix
+++ b/pkgs/development/python-modules/pyhocon/default.nix
@@ -8,7 +8,7 @@
 , mock
 }:
 
-buildPythonPackage rec{
+buildPythonPackage rec {
   pname = "pyhocon";
   version = "0.3.51";
 

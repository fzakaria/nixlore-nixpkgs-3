From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] pythonPackages: grip 4.3.2 -> 4.4.0
Date: Sun, 25 Feb 2018 19:52:22 +0000
Message-ID: <35579.patch.c3e076b2f2c0@nixpkgs.nixlore.dev>
In-Reply-To: <35579@nixpkgs.nixlore.dev>
References: <35579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35579/commits/c3e076b2f2c09dd4247b60817eb0ef954f092f23
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c2317ffa0eb..f4a86bc82133 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4895,14 +4895,14 @@ in {
   };
 
   grip = buildPythonPackage rec {
-    version = "4.3.2";
+    version = "4.4.0";
     name = "grip-${version}";
 
     src = pkgs.fetchFromGitHub {
       owner = "joeyespo";
       repo = "grip";
       rev = "v${version}";
-      sha256 = "05a169sfaj280k7gibbc1rznjn43l5m6l1gpl6a5cmp5r8827khs";
+      sha256 = "1768n3w40qg1njkzqjyl5gkva0h31k8h250821v69imj1zimymag";
     };
     buildInputs = with self; [ pytest responses ];
 

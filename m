From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.numpy: remove unused pythonAtLeast argument
Date: Tue, 29 Dec 2026 10:50:50 +0000
Message-ID: <608874.patch.a6482296ed6f@nixpkgs.nixlore.dev>
In-Reply-To: <608874@nixpkgs.nixlore.dev>
References: <608874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608874/commits/a6482296ed6fa25a7b7ea2833227bf21552f5c20
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229105050.bDV5b0DogiPuZ6hE_XtVd7uROCsl9R7w9C-D-_vbctE@z>

---
 pkgs/development/python-modules/numpy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index d1ae96e60386..31d968466728 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchpatch,
   python,
-  pythonAtLeast,
   buildPythonPackage,
   writeTextFile,
 

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.numpy: remove unused pythonAtLeast argument
Date: Thu, 31 Dec 2026 11:25:44 +0000
Message-ID: <609787.patch.a6482296ed6f@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/a6482296ed6fa25a7b7ea2833227bf21552f5c20
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112544.zf8cc-33vU1dxNXg_1WrOY3GP1BIQRlhSraGzjyItOw@z>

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
 

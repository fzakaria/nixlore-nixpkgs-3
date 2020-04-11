From: "Valentin Lorentz" <progval+github@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/development/python-modules/limnoria/default.nix
Date: Sat, 11 Apr 2020 12:22:35 +0000
Message-ID: <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989/commits/4eb11fee51fd544d7d4c0ca3c4cd0a5ad87610e8
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/limnoria/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 6e15b2502981..8012b94b7d23 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -12,6 +12,7 @@
 , pysocks
 , mock
 , cryptography
+, stdenv
 }:
 
 buildPythonPackage rec {

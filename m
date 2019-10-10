From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/python-modules/lazy_import/default.nix
Date: Thu, 10 Oct 2019 17:50:25 +0000
Message-ID: <70921.patch.8d9a7c531dcc@nixpkgs.nixlore.dev>
In-Reply-To: <70921@nixpkgs.nixlore.dev>
References: <70921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70921/commits/8d9a7c531dcc808504e3cebfefa03b8d65fbd168
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazy_import/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lazy_import/default.nix b/pkgs/development/python-modules/lazy_import/default.nix
index f15182f558b3..cd5a19ec0886 100644
--- a/pkgs/development/python-modules/lazy_import/default.nix
+++ b/pkgs/development/python-modules/lazy_import/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, isPy3k
+{ stdenv, buildPythonPackage, fetchPypi,
 , pytest
 , pytest_xdist
 , six }:

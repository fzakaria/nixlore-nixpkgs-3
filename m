From: "Badi' Abdul-Wahid" <io@badi.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] point to upstream issue
Date: Mon, 11 May 2020 21:56:35 +0000
Message-ID: <87628.patch.2ba8502a9f83@nixpkgs.nixlore.dev>
In-Reply-To: <87628@nixpkgs.nixlore.dev>
References: <87628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87628/commits/2ba8502a9f8368c3848a0aae265525b9c2db54d9
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/python-modules/ipykernel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
index 35bdcaa8a405..edf9d0863a19 100644
--- a/pkgs/development/python-modules/ipykernel/default.nix
+++ b/pkgs/development/python-modules/ipykernel/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     "test_subprocess_error"
     "test_ipython_start_kernel_no_userns"
     
-    # see https://github.com/NixOS/nixpkgs/issues/87626
+    # https://github.com/ipython/ipykernel/issues/506
     "test_unc_paths"    
   ] ++ lib.optionals (pythonOlder "3.8") [
     # flaky test https://github.com/ipython/ipykernel/issues/485

From: =?utf-8?q?Niklas_Th=C3=B6rne?= <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Dropped dependency leftovers.
Date: Fri, 21 Sep 2018 12:46:00 +0000
Message-ID: <47117.patch.1291d5daf961@nixpkgs.nixlore.dev>
In-Reply-To: <47117@nixpkgs.nixlore.dev>
References: <47117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47117/commits/1291d5daf961eef6bce6b712e6788135a67d1d48
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/uftrace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/uftrace/default.nix b/pkgs/development/tools/uftrace/default.nix
index e6bef489ace3..3aa0ab3e9f12 100644
--- a/pkgs/development/tools/uftrace/default.nix
+++ b/pkgs/development/tools/uftrace/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchFromGitHub, libelf, libdwarf, ncurses }:
+{stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   name = "uftrace-${version}";

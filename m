From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] remove nix store to _ show that patch will apply cleanly upon a version bump_
Date: Fri, 16 Feb 2018 14:07:52 +0000
Message-ID: <35039.patch.59e71dae40de@nixpkgs.nixlore.dev>
In-Reply-To: <35039@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039/commits/59e71dae40dea6709768d8c8f5f997970690c9bc
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/z88dk/Makefile.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/z88dk/Makefile.patch b/pkgs/development/compilers/z88dk/Makefile.patch
index 538ea5607256..2f42579fa7a3 100644
--- a/pkgs/development/compilers/z88dk/Makefile.patch
+++ b/pkgs/development/compilers/z88dk/Makefile.patch
@@ -1,5 +1,5 @@
---- /nix/store/lqr8s3yi8gn98gf3xybrmxg2dj1d4li2-source/Makefile	1970-01-01 01:00:01.000000000 +0100
-+++ lqr8s3yi8gn98gf3xybrmxg2dj1d4li2-source/Makefile	2018-02-16 13:28:44.979280387 +0100
+--- joachifm-rtfm/Makefile	1970-01-01 01:00:01.000000000 +0100
++++ joachifm/Makefile	2018-02-16 13:28:44.979280387 +0100
 @@ -8,32 +8,32 @@
  # ---> Configurable parameters are below his point
  prefix ?= /usr/local

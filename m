From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rust-packages: 2016-07-13 -> 2016-07-26
Date: Tue, 26 Jul 2016 18:16:31 +0000
Message-ID: <17281.patch.4a05dc747e02@nixpkgs.nixlore.dev>
In-Reply-To: <17281@nixpkgs.nixlore.dev>
References: <17281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17281/commits/4a05dc747e021abb22f9a1871f49be232da4d9c9
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rust-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index fb16530542a3..28a13adf4cf9 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,9 +7,9 @@
 { runCommand, fetchFromGitHub, git }:
 
 let
-  version = "2016-07-13";
-  rev = "8c0d367a18349078cc33df1eed7394fbaa2d602e";
-  sha256 = "1r59qvzrr1rmjbq8al0qwkc65nd3n512i4pgn9688192d68cjnl8";
+  version = "2016-07-26";
+  rev = "b4dbf6af6672b9f1c0f51cdf4e4aeb11664f3f69";
+  sha256 = "0hzf2yn5yv6r2h4azx4rsbpab73hg3hvk4n6hqa2jr927v1zd5bv";
 
   src = fetchFromGitHub {
       inherit rev;

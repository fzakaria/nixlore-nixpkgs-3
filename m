From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pharo-no-spur: 2015.08.06 -> 2016.02.18
Date: Wed, 06 Apr 2016 06:55:12 +0000
Message-ID: <14488.patch.21cb5fcf785c@nixpkgs.nixlore.dev>
In-Reply-To: <14488@nixpkgs.nixlore.dev>
References: <14488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14488/commits/21cb5fcf785c3359f9780f0cd21473115180d7a0
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/vm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/pharo/vm/default.nix b/pkgs/development/pharo/vm/default.nix
index 9e6ae40b67d5..2dc3cbc3ff99 100644
--- a/pkgs/development/pharo/vm/default.nix
+++ b/pkgs/development/pharo/vm/default.nix
@@ -6,12 +6,12 @@ rec {
   base-url = http://files.pharo.org/vm/src/vm-unix-sources/blessed;
 
   pharo-no-spur = pharo-vm-build rec {
-    version = "2015.08.06";
+    version = "2016.02.18";
     name = "pharo-vm-i386-${version}";
     binary-basename = "pharo-vm";
     src = fetchurl {
       url = "${base-url}/pharo-vm-${version}.tar.bz2";
-      sha256 = "1kmb6phxb94d37awwldwbkj704l6m0c6sv0m54mcz6d4rx41fqgp";
+      sha256 = "16n2zg7v2s1ml0vvpbhkw6khmgn637sr0d7n2b28qm5yc8pfhcj4";
     };
   };
 

From: "Dave Nicponski" <dave.nicponski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unison-ucm 1.0.M1h-alpha -> 1.0.M1i-alpha
Date: Sat, 04 Apr 2020 05:34:05 +0000
Message-ID: <84235.patch.28a9da9b8db7@nixpkgs.nixlore.dev>
In-Reply-To: <84235@nixpkgs.nixlore.dev>
References: <84235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84235/commits/28a9da9b8db7d1df6717201aaf0baab5e70033a2
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/unison/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
index c24786cd9a04..d56b0ccc768d 100644
--- a/pkgs/development/compilers/unison/default.nix
+++ b/pkgs/development/compilers/unison/default.nix
@@ -4,18 +4,18 @@
 
 stdenv.mkDerivation rec {
   pname = "unison-code-manager";
-  milestone_id = "M1h";
+  milestone_id = "M1i";
   version = "1.0.${milestone_id}-alpha";
 
   src = if (stdenv.isDarwin) then
     fetchurl {
       url = "https://github.com/unisonweb/unison/releases/download/release/${milestone_id}/unison-osx.tar.gz";
-      sha256 = "0iivm5gmbk0fq0zr3lvck6p1c2i7i54l3rf70z677529w9irzchp";
+      sha256 = "0ky77js95v41h8f9y1dizxw5r3yh9i8ichkv0qy7dxc4vqmqll6s";
     }
   else
     fetchurl {
       url = "https://github.com/unisonweb/unison/releases/download/release/${milestone_id}/unison-linux64.tar.gz";
-      sha256 = "0fb84c1yn8pidflh7kq696j3v4blkvbk1fsqp36h30p7vv676yci";
+      sha256 = "02zd57lcvc15cvnbr06hf9fidlx9cbgm8az7555k0v26d4h5iayh";
     };
 
   # The tarball is just the prebuilt binary, in the archive root.

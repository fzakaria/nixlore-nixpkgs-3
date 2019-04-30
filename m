From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vala: no vertical align
Date: Tue, 30 Apr 2019 22:36:01 +0000
Message-ID: <60548.patch.2148e70a8bc2@nixpkgs.nixlore.dev>
In-Reply-To: <60548@nixpkgs.nixlore.dev>
References: <60548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60548/commits/2148e70a8bc2309da2c538767a7b1b2685b45411
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 81fa8d23f488..cdbdcda91878 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -108,9 +108,9 @@ in rec {
   };
 
   vala_0_38 = generic {
-    major   = "0.38";
-    minor   = "10";
-    sha256  = "1rdwwqs973qv225v8b5izcgwvqn56jxgr4pa3wxxbliar3aww5sw";
+    major = "0.38";
+    minor = "10";
+    sha256 = "1rdwwqs973qv225v8b5izcgwvqn56jxgr4pa3wxxbliar3aww5sw";
     extraNativeBuildInputs = [ autoconf ] ++ lib.optional stdenv.isDarwin libtool;
   };
 

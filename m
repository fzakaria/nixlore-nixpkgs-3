From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Thu, 08 Mar 2018 01:10:04 +0000
Message-ID: <36469.patch.a4a4b8c0f162@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469/commits/a4a4b8c0f162969be766a1918171eaf62c5485a6
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 6a020e11a4be..f1d6dd365f74 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -67,8 +67,8 @@ in rec {
 
   vala_0_38 = generic {
     major   = "0.38";
-    minor   = "4";
-    sha256  = "1sg5gaq3jhgr9vzh2ypiw475167k150wmyglymr7wwqppmikmcrc";
+    minor   = "8";
+    sha256  = "0b484g7kbsh0jxzfgzmammf8ghh8ny06m80xgmbl6vnn3jsld9rg";
     extraNativeBuildInputs = [ autoconf ] ++ stdenv.lib.optionals stdenv.isDarwin [ libtool expat ];
     extraBuildInputs = [ graphviz ];
   };

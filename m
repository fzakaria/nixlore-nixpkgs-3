From: "William Roe" <willroe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Added wjlroe (me) as maintainer of this new Exercism package
Date: Thu, 10 Jul 2014 14:05:26 +0000
Message-ID: <3233.patch.09209878c6e2@nixpkgs.nixlore.dev>
In-Reply-To: <3233@nixpkgs.nixlore.dev>
References: <3233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3233/commits/09209878c6e2caf8673ddf9f7800efdaa3ee75ec
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                         | 1 +
 pkgs/development/tools/exercism/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index f2fe38e8e56c..f31102e47a30 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -101,6 +101,7 @@
   vlstill = "Vladimír Štill <xstill@fi.muni.cz>";
   winden = "Antonio Vargas Gonzalez <windenntw@gmail.com>";
   wizeman = "Ricardo M. Correia <rcorreia@wizy.org>";
+  wjlroe = "William Roe <willroe@gmail.com>";
   wmertens = "Wout Mertens <Wout.Mertens@gmail.com>";
   z77z = "Marco Maggesi <maggesi@math.unifi.it>";
   zef = "Zef Hemel <zef@zef.me>";
diff --git a/pkgs/development/tools/exercism/default.nix b/pkgs/development/tools/exercism/default.nix
index a070c11b4cc3..56434ec38d99 100644
--- a/pkgs/development/tools/exercism/default.nix
+++ b/pkgs/development/tools/exercism/default.nix
@@ -42,5 +42,6 @@ stdenv.mkDerivation rec {
     homepage    = http://exercism.io;
     license     = stdenv.lib.licenses.mit;
     platforms   = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.wjlroe ];
   };
 }

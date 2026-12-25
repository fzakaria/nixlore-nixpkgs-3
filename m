From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/37] python3Packages.django-hijack: pin to flit-core 3.x
Date: Fri, 25 Dec 2026 15:54:46 +0000
Message-ID: <607269.patch.c15450dd0019@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/c15450dd001987a5f3112d3b111fd99a5eedb457
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-hijack/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/django-hijack/default.nix b/pkgs/development/python-modules/django-hijack/default.nix
index 3d5e132e8f14..0d168761493f 100644
--- a/pkgs/development/python-modules/django-hijack/default.nix
+++ b/pkgs/development/python-modules/django-hijack/default.nix
@@ -5,6 +5,7 @@
   nix-update-script,
 
   # build-system
+  flit-core_3,
   flit-gettext,
   flit-scm,
 
@@ -30,6 +31,7 @@ buildPythonPackage rec {
   };
 
   build-system = [
+    flit-core_3
     flit-gettext
     flit-scm
   ];

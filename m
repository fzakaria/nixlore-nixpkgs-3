From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] pythonPackages.django: 1.11.12 -> 1.11.13
Date: Sat, 16 Jun 2018 12:55:40 +0000
Message-ID: <42101.patch.a2ce9bb6107b@nixpkgs.nixlore.dev>
In-Reply-To: <42101@nixpkgs.nixlore.dev>
References: <42101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42101/commits/a2ce9bb6107b697fac39c35d3824e06e819d59ba
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://docs.djangoproject.com/en/1.11/releases/1.11.13/ for release
information

(cherry picked from commit 8733a3b9323348a84d6ab2f04a769dc774ea3edc)
Signed-off-by: Lancelot SIX <lsix@lancelotsix.com>
---
 pkgs/development/python-modules/django/1_11.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/1_11.nix b/pkgs/development/python-modules/django/1_11.nix
index 8dead5644858..ada73a7e8180 100644
--- a/pkgs/development/python-modules/django/1_11.nix
+++ b/pkgs/development/python-modules/django/1_11.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "Django";
-  version = "1.11.12";
+  version = "1.11.13";
 
   disabled = pythonOlder "2.7";
 
   src = fetchurl {
     url = "http://www.djangoproject.com/m/releases/1.11/${pname}-${version}.tar.gz";
-    sha256 = "1szjha338grhf9dq0wpbrqwvak597shsx474pm5j67kn09xqqfad";
+    sha256 = "19d4c1rlbhmbvbxvskvqjb2aw4dnf2cqi1hhdh11ykdy1a7gxba6";
   };
 
   patches = stdenv.lib.optionals withGdal [

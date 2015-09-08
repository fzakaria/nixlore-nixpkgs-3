From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upass: 0.1.2 -> 0.1.3
Date: Tue, 08 Sep 2015 19:10:41 +0000
Message-ID: <9729.patch.7cfed9273c1f@nixpkgs.nixlore.dev>
In-Reply-To: <9729@nixpkgs.nixlore.dev>
References: <9729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9729/commits/7cfed9273c1f6eba2accadc6854e29d28e50a873
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 417a31d1ab30..4ca2faec8ef1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14905,12 +14905,12 @@ let
   };
 
   upass = buildPythonPackage rec {
-    version = "0.1.2";
+    version = "0.1.3";
     name = "upass-${version}";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/u/upass/upass-${version}.tar.gz";
-      sha256 = "1navsygidw77kr8ap8wlfwvjn3gf0chrq896yv8s4nfmaqpm39zc";
+      sha256 = "1gwp1b2xydc06pnj4a7kwadzs81fizqiyrq07l82dqjx4zkwn292";
     };
 
     propagatedBuildInputs = with pythonPackages; [

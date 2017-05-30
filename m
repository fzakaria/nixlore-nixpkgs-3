From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.pytest-localserver: 0.3.5 -> 0.3.7
Date: Tue, 30 May 2017 13:41:32 +0000
Message-ID: <26238.patch.e5fd8d3a3e02@nixpkgs.nixlore.dev>
In-Reply-To: <26238@nixpkgs.nixlore.dev>
References: <26238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26238/commits/e5fd8d3a3e02209432f22e80aab61bc47dcf8f71
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 107fd715b948..9fcbe02c07f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5281,11 +5281,11 @@ in {
 
   pytest-localserver = buildPythonPackage rec {
     name = "pytest-localserver-${version}";
-    version = "0.3.5";
+    version = "0.3.7";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/p/pytest-localserver/${name}.tar.gz";
-      sha256 = "0dvqspjr6va55zwmnnc2mmpqc7mm65kxig9ya44x1z8aadzxpa4p";
+      sha256 = "1c11hn61n06ms0wmw6536vs5k4k9hlndxsb3p170nva56a9dfa6q";
     };
 
     propagatedBuildInputs = with self; [ werkzeug ];

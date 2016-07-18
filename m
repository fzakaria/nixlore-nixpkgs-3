From: =?utf-8?q?Martin_Gammels=C3=A6ter?= <martin@mg.am>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypy-lang: 0.4.2 -> 0.4.3
Date: Mon, 18 Jul 2016 08:35:21 +0000
Message-ID: <17058.patch.fabe96ea4aae@nixpkgs.nixlore.dev>
In-Reply-To: <17058@nixpkgs.nixlore.dev>
References: <17058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17058/commits/fabe96ea4aaee89d596fa132d2b383a8d78b23de
X-GitHub-Login: martingms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mypy-lang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/mypy-lang/default.nix b/pkgs/development/tools/mypy-lang/default.nix
index d5baf9949449..ebce2b86c1f7 100644
--- a/pkgs/development/tools/mypy-lang/default.nix
+++ b/pkgs/development/tools/mypy-lang/default.nix
@@ -2,14 +2,14 @@
 
 python35Packages.buildPythonApplication rec {
   name = "mypy-lang-${version}";
-  version = "0.4.2";
+  version = "0.4.3";
 
   # Tests not included in pip package.
   doCheck = false;
 
   src = fetchurl {
     url = "mirror://pypi/m/mypy-lang/${name}.tar.gz";
-    sha256 = "12vwgzbpv0n403dvzas5ckw0f62slqk5j3024y65hi9n95r34rws";
+    sha256 = "11d8195xg8hksyh2qapbv66jvjgfpjwkc61nwljcfq9si144f2nb";
   };
 
   propagatedBuildInputs = with python35Packages; [ lxml ];

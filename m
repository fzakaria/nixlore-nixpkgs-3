From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.hypothesis: 4.41.0 -> 4.51.1
Date: Fri, 20 Dec 2019 18:59:18 +0000
Message-ID: <76111.patch.f886347d86ef@nixpkgs.nixlore.dev>
In-Reply-To: <76111@nixpkgs.nixlore.dev>
References: <76111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76111/commits/f886347d86ef42aed711e923a60620d17954c4c4
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index ec9c5ecefa0f..fb37ab48f18b 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
   # pytz fake_factory django numpy pytest
   # If you need these, you can just add them to your environment.
 
-  version = "4.41.0";
+  version = "4.51.1";
   pname = "hypothesis";
 
   # Use github tarballs that includes tests
@@ -36,5 +36,6 @@ buildPythonPackage rec {
     description = "A Python library for property based testing";
     homepage = https://github.com/HypothesisWorks/hypothesis;
     license = licenses.mpl20;
+    maintainers = with maintainers; [ pamplemousse ];
   };
 }

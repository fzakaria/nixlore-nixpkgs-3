From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python: pycryptopp: 0.6.0.1206569328141510525648634803928199668821045408958 -> 0.7.1.869544967005693312591928092448767568728501330214
Date: Mon, 12 Nov 2018 13:19:20 +0000
Message-ID: <50269.patch.389d863b72c9@nixpkgs.nixlore.dev>
In-Reply-To: <50269@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269/commits/389d863b72c9e086f448f2e3d029e50386f4bfdc
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycryptopp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptopp/default.nix b/pkgs/development/python-modules/pycryptopp/default.nix
index 785da4f6dc88..06045a58393a 100644
--- a/pkgs/development/python-modules/pycryptopp/default.nix
+++ b/pkgs/development/python-modules/pycryptopp/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "pycryptopp";
-  version = "0.6.0.1206569328141510525648634803928199668821045408958";
+  version = "0.7.1.869544967005693312591928092448767568728501330214";
   disabled = isPy3k || isPyPy;  # see https://bitbucket.org/pypy/pypy/issue/1190/
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0n90h1yg7bfvlbhnc54xb6dbqm286ykaksyg04kxlhyjgf8mhq8i";
+    sha256 = "08ad57a1a39b7ed23c173692281da0b8d49d98ad3dcc09f8cca6d901e142699f";
   };
 
   # Prefer crypto++ library from the Nix store over the one that's included

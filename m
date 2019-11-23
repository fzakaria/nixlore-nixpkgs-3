From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ! fixup meta
Date: Sat, 23 Nov 2019 21:06:31 +0000
Message-ID: <73988.patch.b8853c364199@nixpkgs.nixlore.dev>
In-Reply-To: <73988@nixpkgs.nixlore.dev>
References: <73988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73988/commits/b8853c3641996a4bfb88aec23c977d31aa18ece8
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arviz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 1ab4ee08f1fc..ba941503548c 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -72,8 +72,8 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    description = "ArviZ is a Python package for exploratory analysis of Bayesian models.";
-    homepage = https://github.com/arviz-devs/arviz;
+    description = "ArviZ is a Python package for exploratory analysis of Bayesian models";
+    homepage = "https://arviz-devs.github.io/arviz/";
     license = licenses.asl20;
     maintainers = [ maintainers.omnipotententity ];
   };

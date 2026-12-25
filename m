From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jpylyzer: 2.3.0b2 -> 2.3.0
Date: Fri, 25 Dec 2026 13:08:11 +0000
Message-ID: <607208.patch.a9444eb016b0@nixpkgs.nixlore.dev>
In-Reply-To: <607208@nixpkgs.nixlore.dev>
References: <607208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607208/commits/a9444eb016b00b393ab0ad6099a3bdc56e498bfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jpylyzer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jpylyzer/default.nix b/pkgs/development/python-modules/jpylyzer/default.nix
index a1468b0613ae..be6b60277cdf 100644
--- a/pkgs/development/python-modules/jpylyzer/default.nix
+++ b/pkgs/development/python-modules/jpylyzer/default.nix
@@ -24,14 +24,14 @@ let
 in
 buildPythonPackage rec {
   pname = "jpylyzer";
-  version = "2.3.0b2";
+  version = "2.3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "openpreserve";
     repo = "jpylyzer";
     rev = version;
-    hash = "sha256-FTkkti7NSw/pF9BH1sAKcwDbA5M8oX4Ii4+oFTUsQiE=";
+    hash = "sha256-jnorRXRvtUxST7py2xqRwkqxNw0GGjL8iX5keHoMpvs=";
   };
 
   propagatedBuildInputs = [ six ];

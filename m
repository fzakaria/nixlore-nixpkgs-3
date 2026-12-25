From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.forecast-solar: pin to pytest 9.1
Date: Fri, 25 Dec 2026 19:17:02 +0000
Message-ID: <607345.patch.ea097774ed22@nixpkgs.nixlore.dev>
In-Reply-To: <607345@nixpkgs.nixlore.dev>
References: <607345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607345/commits/ea097774ed22f968670627b331a87ba7c48f231c
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/forecast-solar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/forecast-solar/default.nix b/pkgs/development/python-modules/forecast-solar/default.nix
index 3b021b248397..9209549a1c3a 100644
--- a/pkgs/development/python-modules/forecast-solar/default.nix
+++ b/pkgs/development/python-modules/forecast-solar/default.nix
@@ -8,7 +8,7 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytest-freezer,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy,
   uv-build,
   yarl,
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytest-freezer
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 

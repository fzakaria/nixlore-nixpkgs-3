From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] pypeg2: 2.15.1 -> 2.15.2 (fix build)
Date: Thu, 18 Aug 2016 15:15:19 +0000
Message-ID: <17825.patch.e0b29b4541c1@nixpkgs.nixlore.dev>
In-Reply-To: <17825@nixpkgs.nixlore.dev>
References: <17825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17825/commits/e0b29b4541c15e967bcfac93961a26c5a62bf9e3
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ace7bbb06c966f1c4c4dfa96ebfc0eeffee4874d)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94274c5e72da..c13aff2a6cd3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -28207,12 +28207,12 @@ in modules // {
   };
 
   pypeg2 = buildPythonPackage rec {
-    version = "2.15.1";
+    version = "2.15.2";
     name = "pypeg2-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/p/pyPEG2/pyPEG2-${version}.tar.gz";
-      sha256 = "f4814a5f9c84bbb0794bef8d2a5871f4aed25366791c55e2162681873ad8bd21";
+      sha256 = "0v8ziaam2r637v94ra4dbjw6jzxz99gs5x4i585kgag1v204yb9b";
     };
 
     meta = {

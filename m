From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomelcloudhome: 0.3.3 -> 0.3.4
Date: Fri, 18 Dec 2026 14:07:48 +0000
Message-ID: <604224.patch.bdf8fab70b94@nixpkgs.nixlore.dev>
In-Reply-To: <604224@nixpkgs.nixlore.dev>
References: <604224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604224/commits/bdf8fab70b948c4a0a640fed2dbec3cfbaa12619
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomelcloudhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomelcloudhome/default.nix b/pkgs/development/python-modules/aiomelcloudhome/default.nix
index d86227546608..85bafcc481e7 100644
--- a/pkgs/development/python-modules/aiomelcloudhome/default.nix
+++ b/pkgs/development/python-modules/aiomelcloudhome/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomelcloudhome";
-  version = "0.3.3";
+  version = "0.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "aiomelcloudhome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KlyCoCIl5/8dVcqlKR1cuQwvvMT5moAxw9LqlLa/2Xw=";
+    hash = "sha256-iGtd8riCzaiPcVwpcA/Su4QNojZOVUim3YdeqAloxQs=";
   };
 
   build-system = [ hatchling ];

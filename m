From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.term-image: 0.7.2 -> 0.7.3
Date: Sun, 20 Dec 2026 16:13:35 +0000
Message-ID: <605109.patch.fe702e3bb2e1@nixpkgs.nixlore.dev>
In-Reply-To: <605109@nixpkgs.nixlore.dev>
References: <605109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605109/commits/fe702e3bb2e14259dcbbfcc8e1a7fdd941cd5356
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220161335.BCvRshWcuuupjynxH_t7wkErYVkkgp7cBUum7Jo4l1M@z>

---
 pkgs/development/python-modules/term-image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
index c69ac8280903..b3f44f9c8943 100644
--- a/pkgs/development/python-modules/term-image/default.nix
+++ b/pkgs/development/python-modules/term-image/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "term-image";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnonymouX47";
     repo = "term-image";
     tag = "v${version}";
-    hash = "sha256-uA04KHKLXW0lx1y5brpCDARLac4/C8VmVinVMkEtTdM=";
+    hash = "sha256-G6e3/3s0YMaWPC4kVPTzkTJpq0laEheRPuypEJBbg+w=";
   };
 
   # Override the overly strict `tool.pytest.ini_options.filterwarnings`

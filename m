From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyairnow: 1.4.1 -> 1.4.2
Date: Thu, 31 Dec 2026 08:26:48 +0000
Message-ID: <609744.patch.4a4961503c9d@nixpkgs.nixlore.dev>
In-Reply-To: <609744@nixpkgs.nixlore.dev>
References: <609744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609744/commits/4a4961503c9db73ce0f9235d3b4cb4cc2bdc2835
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyairnow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyairnow/default.nix b/pkgs/development/python-modules/pyairnow/default.nix
index eedbcd4fdb8f..c5883ac04349 100644
--- a/pkgs/development/python-modules/pyairnow/default.nix
+++ b/pkgs/development/python-modules/pyairnow/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pyairnow";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "asymworks";
     repo = "pyairnow";
     tag = "v${version}";
-    hash = "sha256-g2WuknWP7FKhjM+mCJ92gsfXO2NrAkBbFOExoztudnA=";
+    hash = "sha256-yqMI5A5pD7GNDUnV+98okQuhjklvlFubKtEP8IftH0k=";
   };
 
   build-system = [ poetry-core ];

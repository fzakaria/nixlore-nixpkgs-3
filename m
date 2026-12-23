From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynina: 1.0.5 -> 2.0.1
Date: Wed, 23 Dec 2026 06:04:56 +0000
Message-ID: <606288.patch.6efe40b0eabd@nixpkgs.nixlore.dev>
In-Reply-To: <606288@nixpkgs.nixlore.dev>
References: <606288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606288/commits/6efe40b0eabd6eca2248e05489e9e7a0821c093b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynina/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynina/default.nix b/pkgs/development/python-modules/pynina/default.nix
index ce394037fc69..6da3f1e7517a 100644
--- a/pkgs/development/python-modules/pynina/default.nix
+++ b/pkgs/development/python-modules/pynina/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pynina";
-  version = "1.0.5";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-GvFilu+HKO9P7kex/tow73/2uxehFOInnTSRLYs1vIw=";
+    hash = "sha256-cxEuRZKfNqmexGl6ANF2vDq9yZ1l2e8fHlwJwdGiRzs=";
   };
 
   postPatch = ''

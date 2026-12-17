From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-network-connectivity: 2.19.0 -> 2.20.0
Date: Thu, 17 Dec 2026 08:43:00 +0000
Message-ID: <603587.patch.f826f0b84876@nixpkgs.nixlore.dev>
In-Reply-To: <603587@nixpkgs.nixlore.dev>
References: <603587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603587/commits/f826f0b848764e5362cd5501d4a52446ff6e500e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-network-connectivity/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-network-connectivity/default.nix b/pkgs/development/python-modules/google-cloud-network-connectivity/default.nix
index aab5db5efb61..9cae5b00f452 100644
--- a/pkgs/development/python-modules/google-cloud-network-connectivity/default.nix
+++ b/pkgs/development/python-modules/google-cloud-network-connectivity/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-network-connectivity";
-  version = "2.19.0";
+  version = "2.20.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "google_cloud_network_connectivity";
-    hash = "sha256-p8qrx637mwfHTrw3jR9JvdqIiIDZwDl+RV/X7r9SMKM=";
+    hash = "sha256-A1BoD6aKQ+4GQuqzMMmfgLcz+kXbm/Ftqt8/hiv0/dA=";
   };
 
   build-system = [ setuptools ];

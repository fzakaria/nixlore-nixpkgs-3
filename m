From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-logging: 3.17.0 -> 3.17.3
Date: Fri, 27 Nov 2026 17:10:51 +0000
Message-ID: <594266.patch.261505cb08fc@nixpkgs.nixlore.dev>
In-Reply-To: <594266@nixpkgs.nixlore.dev>
References: <594266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594266/commits/261505cb08fc6c30cfaf1b497122c1f7c3717706
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-logging/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-logging/default.nix b/pkgs/development/python-modules/google-cloud-logging/default.nix
index 3b254692bf52..f0dbc250807c 100644
--- a/pkgs/development/python-modules/google-cloud-logging/default.nix
+++ b/pkgs/development/python-modules/google-cloud-logging/default.nix
@@ -23,13 +23,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-logging";
-  version = "3.17.0";
+  version = "3.17.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_logging";
     inherit version;
-    hash = "sha256-1zQ/K4K0+ekkS/yKunrQNMQV+bu0Be0o0RJao30nC3I=";
+    hash = "sha256-lAOSkNOSJwnGyiGSecBejBuwsfp/UJyfAhzYq9XcjEQ=";
   };
 
   build-system = [ setuptools ];

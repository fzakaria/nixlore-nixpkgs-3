From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.noaa-coops: 1.0.0 -> 1.0.1
Date: Tue, 29 Dec 2026 20:49:42 +0000
Message-ID: <609106.patch.5aba31863f99@nixpkgs.nixlore.dev>
In-Reply-To: <609106@nixpkgs.nixlore.dev>
References: <609106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609106/commits/5aba31863f99ad95083ec9832cd949a56a8a0a12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/noaa-coops/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/noaa-coops/default.nix b/pkgs/development/python-modules/noaa-coops/default.nix
index f46e551467fe..b29dea4fc33e 100644
--- a/pkgs/development/python-modules/noaa-coops/default.nix
+++ b/pkgs/development/python-modules/noaa-coops/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "noaa-coops";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "noaa_coops";
     inherit version;
-    hash = "sha256-VF7mYnaZ2Qnk0DX64U9c2PQ1mMzWMk6IhA1qoYEAP94=";
+    hash = "sha256-dSMElM28kw+o/h0IsfGfu/OXYFtdpUROyx282uqxzLU=";
   };
 
   build-system = [ hatchling ];

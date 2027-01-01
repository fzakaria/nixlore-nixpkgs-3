From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mqtt2influxdb: 2.0.6 -> 2.3.1
Date: Fri, 01 Jan 2027 23:28:33 +0000
Message-ID: <610354.patch.c889dad459ba@nixpkgs.nixlore.dev>
In-Reply-To: <610354@nixpkgs.nixlore.dev>
References: <610354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610354/commits/c889dad459badda529400f95ed73cb7f21ad4746
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mqtt2influxdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mqtt2influxdb/default.nix b/pkgs/development/python-modules/mqtt2influxdb/default.nix
index 1be6c619707f..1a99cab12eff 100644
--- a/pkgs/development/python-modules/mqtt2influxdb/default.nix
+++ b/pkgs/development/python-modules/mqtt2influxdb/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "mqtt2influxdb";
-  version = "2.0.6";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hardwario";
     repo = "mqtt2influxdb";
     tag = "v${version}";
-    hash = "sha256-DS1k3JcTUK0yXRkJSFMeIZHSXpiIgSXJPZb3+72Wqko=";
+    hash = "sha256-9HV68QEQWxawqSuWq5aPRVBzvKC5981bog97Ra9Bp/8=";
   };
 
   build-system = [ hatchling ];

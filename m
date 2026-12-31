From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nc-dnsapi: 0.1.6 -> 1.0.0
Date: Thu, 31 Dec 2026 23:21:08 +0000
Message-ID: <609979.patch.2ddad92ec161@nixpkgs.nixlore.dev>
In-Reply-To: <609979@nixpkgs.nixlore.dev>
References: <609979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609979/commits/2ddad92ec161ac4c1cd5b6f41208d411715c623e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nc-dnsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nc-dnsapi/default.nix b/pkgs/development/python-modules/nc-dnsapi/default.nix
index f81841ba942a..3c087418f6b1 100644
--- a/pkgs/development/python-modules/nc-dnsapi/default.nix
+++ b/pkgs/development/python-modules/nc-dnsapi/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "nc-dnsapi";
-  version = "0.1.6";
+  version = "1.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "nbuchwitz";
     repo = "nc_dnsapi";
     rev = "v${version}";
-    hash = "sha256-OE4+wJbJbUZ+YB5J5OyvytLFCcrnXCeZEqmphHKKprQ=";
+    hash = "sha256-j2B9zYXUtIhAhIX+Y6TLE3EQftQ5M8VJdh93iXkmm64=";
   };
 
   propagatedBuildInputs = [ requests ];

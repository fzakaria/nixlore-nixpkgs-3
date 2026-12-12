From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.grpcio-channelz: 1.85.1 -> 1.86.0
Date: Sat, 12 Dec 2026 15:20:02 +0000
Message-ID: <601400.patch.475242480b95@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/475242480b95a49f062a6d932a4f107b7fd21fa0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152002.VUlxR4DmkMqnYr_N3AdLiuvC3lrNBEtz5PW4cyhPEZQ@z>

---
 pkgs/development/python-modules/grpcio-channelz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-channelz/default.nix b/pkgs/development/python-modules/grpcio-channelz/default.nix
index 2a16c646c6d9..5a05b3d01194 100644
--- a/pkgs/development/python-modules/grpcio-channelz/default.nix
+++ b/pkgs/development/python-modules/grpcio-channelz/default.nix
@@ -12,13 +12,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-channelz";
-  version = "1.85.1";
+  version = "1.86.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_channelz";
     inherit version;
-    hash = "sha256-urkzSagg5xTGuCfjdLsQiW2/as+kXfa2zPqa8TMB5No=";
+    hash = "sha256-xzQqLKWrghBRsE7CPoLU44Sjay/CxvXw+PymYiaGRfo=";
   };
 
   build-system = [ setuptools ];

From: "Ben Moseley" <ben@borde.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] Upgrading Grafana 1.8.0-rc1 -> 1.9.1
Date: Sat, 17 Jan 2015 11:00:39 +0000
Message-ID: <5812.patch.80ab18f2692f@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/80ab18f2692f4b80eb512ddf87bafa5bd656ceec
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/grafana/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/grafana/default.nix b/pkgs/development/tools/misc/grafana/default.nix
index 9337bf4052fe..ecfd0e1fb8bd 100644
--- a/pkgs/development/tools/misc/grafana/default.nix
+++ b/pkgs/development/tools/misc/grafana/default.nix
@@ -4,11 +4,11 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "grafana-${version}";
-  version = "1.8.0-rc1";
+  version = "1.9.1";
 
   src = fetchurl {
     url = "http://grafanarel.s3.amazonaws.com/${name}.zip";
-    sha256 = "1wx4zwkpgvb8lxcrkp67zgqd8aqms4bnxzwz3i9190sl55j1yf4i";
+    sha256 = "1zyzsbspxrzaf2kk6fysp6c3y025s6nd75rc2p9qq9q95dv8fj23";
   };
 
   buildInputs = [ unzip ];

From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meta: Add sheenobu as maintainer for relevant packages.
Date: Wed, 16 Mar 2016 01:47:06 +0000
Message-ID: <13949.patch.0cae22a3703d@nixpkgs.nixlore.dev>
In-Reply-To: <13949@nixpkgs.nixlore.dev>
References: <13949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13949/commits/0cae22a3703d43a48efb5cf47ecef0dcedb62577
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freeradius: add sheenobu as maintainer

sipsak: add sheenobu as maintainer
---
 pkgs/servers/freeradius/default.nix      | 1 +
 pkgs/tools/networking/sipsak/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/servers/freeradius/default.nix b/pkgs/servers/freeradius/default.nix
index 818cc30b0545..a959555684e1 100644
--- a/pkgs/servers/freeradius/default.nix
+++ b/pkgs/servers/freeradius/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
     homepage = http://freeradius.org/;
     description = "A modular, high performance free RADIUS suite";
     license = stdenv.lib.licenses.gpl2;
+    maintainers = with maintainers; [ sheenobu ];
   };
 
 }
diff --git a/pkgs/tools/networking/sipsak/default.nix b/pkgs/tools/networking/sipsak/default.nix
index 941e1d809ba1..7242417bf2be 100644
--- a/pkgs/tools/networking/sipsak/default.nix
+++ b/pkgs/tools/networking/sipsak/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/sipwise/sipsak;
     description = "SIP Swiss army knife";
     license = stdenv.lib.licenses.gpl2;
+    maintainers = with maintainers; [ sheenobu ];
   };
 
 }

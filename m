From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] zabbix: 3.4.3 -> 3.4.4
Date: Thu, 02 Nov 2017 09:15:17 +0000
Message-ID: <31123.patch.81c22a110f0f@nixpkgs.nixlore.dev>
In-Reply-To: <31123@nixpkgs.nixlore.dev>
References: <31123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31123/commits/81c22a110f0fa5eeb0cb28e103150079404fce05
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/default.nix b/pkgs/servers/monitoring/zabbix/default.nix
index d2e6b5a7b91f..8c4302b95aa8 100644
--- a/pkgs/servers/monitoring/zabbix/default.nix
+++ b/pkgs/servers/monitoring/zabbix/default.nix
@@ -1,12 +1,11 @@
 { stdenv, fetchurl, pkgconfig, postgresql, curl, openssl, zlib, pcre, libevent, libiconv }:
 
 let
-
-  version = "3.4.3";
+  version = "3.4.4";
 
   src = fetchurl {
     url = "mirror://sourceforge/zabbix/zabbix-${version}.tar.gz";
-    sha256 = "1kyq9y6mlrb824v60c7h2hjjrlysdmmz64sxj3is2cnk0fspvs00";
+    sha256 = "192klcwypbcsfs4q7jrs1cqfqk8pzwrg7dhaxhig6hfll1r4xs1f";
   };
 
 in

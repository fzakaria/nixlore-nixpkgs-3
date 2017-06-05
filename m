From: "Tristan Helmich" <tristan.helmich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarr: 2.0.0.4689 -> 2.0.0.4753
Date: Mon, 05 Jun 2017 11:01:24 +0000
Message-ID: <26395.patch.e2bd407aef64@nixpkgs.nixlore.dev>
In-Reply-To: <26395@nixpkgs.nixlore.dev>
References: <26395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26395/commits/e2bd407aef64818a0811597146b6ef8f141f9974
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sonarr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
index de147e31da76..bd921df6e528 100644
--- a/pkgs/servers/sonarr/default.nix
+++ b/pkgs/servers/sonarr/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "sonarr-${version}";
-  version = "2.0.0.4689";
+  version = "2.0.0.4753";
 
   src = fetchurl {
     url = "http://download.sonarr.tv/v2/master/mono/NzbDrone.master.${version}.mono.tar.gz";
-    sha256 = "056ndn98byn6gkiq46vn8pl0s715ni7wklxnmid2hk5xwyjy7bwk";
+    sha256 = "1rhdnd37fd5a4wbnrd817bf7ln4095kzmv283kmm8fz93nmmc19c";
   };
 
   buildInputs = [

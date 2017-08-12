From: "Tristan Helmich" <tristan.helmich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarr: 2.0.0.4753 -> 2.0.0.4928
Date: Sat, 12 Aug 2017 08:32:26 +0000
Message-ID: <28180.patch.73e01c549e23@nixpkgs.nixlore.dev>
In-Reply-To: <28180@nixpkgs.nixlore.dev>
References: <28180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28180/commits/73e01c549e23c915945e006162e8005525457e8c
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sonarr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
index 3c096a0d52e8..20fb74924d3e 100644
--- a/pkgs/servers/sonarr/default.nix
+++ b/pkgs/servers/sonarr/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "sonarr-${version}";
-  version = "2.0.0.4753";
+  version = "2.0.0.4928";
 
   src = fetchurl {
     url = "http://download.sonarr.tv/v2/master/mono/NzbDrone.master.${version}.mono.tar.gz";
-    sha256 = "1rhdnd37fd5a4wbnrd817bf7ln4095kzmv283kmm8fz93nmmc19c";
+    sha256 = "0wggh8z5dmkkcgbb1hzikia55djdqmbqz2dpzx1iyvgys7y5n8xm";
   };
 
   buildInputs = [

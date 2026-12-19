From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagiosPlugins.check_ssl_cert: 2.103.8 -> 2.104.0
Date: Sat, 19 Dec 2026 07:22:05 +0000
Message-ID: <604554.patch.10a16828408e@nixpkgs.nixlore.dev>
In-Reply-To: <604554@nixpkgs.nixlore.dev>
References: <604554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604554/commits/10a16828408e7b12ec17c3b55911a2c5da846f0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/nagios-plugins/check_ssl_cert/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
index 82de1c78b984..1557c32a8b3a 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "check_ssl_cert";
-  version = "2.103.8";
+  version = "2.104.0";
 
   src = fetchFromGitHub {
     owner = "matteocorti";
     repo = "check_ssl_cert";
     tag = "v${version}";
-    hash = "sha256-/9MCu7BvxNJEfnynDvhcfCQaGtw/wpQW+rOFaS2syWI=";
+    hash = "sha256-f/rk8WkYK0J9tMxtjQhktS+covr+IDNprwORGIUgXxY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

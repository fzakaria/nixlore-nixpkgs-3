From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagiosPlugins.check_ssl_cert: 2.104.0 -> 2.111.2
Date: Thu, 31 Dec 2026 11:23:19 +0000
Message-ID: <609785.patch.b0cd491ff404@nixpkgs.nixlore.dev>
In-Reply-To: <609785@nixpkgs.nixlore.dev>
References: <609785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609785/commits/b0cd491ff404406a68d950ccf066ee01e6af0a7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/nagios-plugins/check_ssl_cert/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
index 1557c32a8b3a..7e9ab42ec1a0 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "check_ssl_cert";
-  version = "2.104.0";
+  version = "2.111.2";
 
   src = fetchFromGitHub {
     owner = "matteocorti";
     repo = "check_ssl_cert";
     tag = "v${version}";
-    hash = "sha256-f/rk8WkYK0J9tMxtjQhktS+covr+IDNprwORGIUgXxY=";
+    hash = "sha256-b+VfKVd7H20C8q/2JRvAftkpbtwNYCm/bBPCT0No45k=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

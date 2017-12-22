From: "Bert Moens" <bert.moens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rhvoice: remove commented version
Date: Fri, 22 Dec 2017 14:45:12 +0000
Message-ID: <32979.patch.23a8266acfa7@nixpkgs.nixlore.dev>
In-Reply-To: <32979@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979/commits/23a8266acfa704ad55951784e18abb098b7cce1f
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rhvoice/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/rhvoice/default.nix b/pkgs/applications/audio/rhvoice/default.nix
index 6cd4b29be109..1de144f104a4 100644
--- a/pkgs/applications/audio/rhvoice/default.nix
+++ b/pkgs/applications/audio/rhvoice/default.nix
@@ -3,7 +3,6 @@
 
 stdenv.mkDerivation rec {
   name = "rhvoice-${version}";
-  #version = "2017-09-24";
   version = "0.5";
 
   src = fetchFromGitHub {

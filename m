From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flameshot: use pname
Date: Thu, 01 Aug 2019 06:12:50 +0000
Message-ID: <65710.patch.823cc5d1987b@nixpkgs.nixlore.dev>
In-Reply-To: <65710@nixpkgs.nixlore.dev>
References: <65710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65710/commits/823cc5d1987b17a9863421c4ec8d0b6144952b7e
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/flameshot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
index ec4865a16629..ad6ed6acb4cc 100644
--- a/pkgs/tools/misc/flameshot/default.nix
+++ b/pkgs/tools/misc/flameshot/default.nix
@@ -6,7 +6,7 @@
 #   services.dbus.packages = [ pkgs.flameshot ];
 #   environment.systemPackages = [ pkgs.flameshot ];
 mkDerivation rec {
-  name = "flameshot-${version}";
+  pname = "flameshot";
   version = "0.6.0";
 
   src = fetchFromGitHub {

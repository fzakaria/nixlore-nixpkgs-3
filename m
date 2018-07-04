From: "keks" <keks@cryptoscope.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix package name
Date: Wed, 04 Jul 2018 22:50:08 +0000
Message-ID: <43051.patch.9cc7a4d6f410@nixpkgs.nixlore.dev>
In-Reply-To: <43051@nixpkgs.nixlore.dev>
References: <43051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43051/commits/9cc7a4d6f41090a3f80c3e39aab26d25732a88ce
X-GitHub-Login: keks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ssb/patchwork-classic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ssb/patchwork-classic/default.nix b/pkgs/applications/networking/ssb/patchwork-classic/default.nix
index 361aac4f122c..1f8d0cba6d05 100644
--- a/pkgs/applications/networking/ssb/patchwork-classic/default.nix
+++ b/pkgs/applications/networking/ssb/patchwork-classic/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
 
   version = "2.12.0";
 
-  name = "patchwork-clasic-${version}";
+  name = "patchwork-classic-${version}";
 
   src = fetchurl {
     url    = "https://github.com/ssbc/patchwork-classic-electron/releases/download/v2.12.0/ssb-patchwork-electron_2.12.0_linux-amd64.deb";

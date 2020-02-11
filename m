From: "Benjamin Slade" <slade@jnanam.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: 2019.10 -> 2020.1
Date: Tue, 11 Feb 2020 05:30:23 +0000
Message-ID: <79797.patch.8b6083816049@nixpkgs.nixlore.dev>
In-Reply-To: <79797@nixpkgs.nixlore.dev>
References: <79797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79797/commits/8b6083816049b23d8d88e2f00346e077f940060e
X-GitHub-Login: emacsomancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mullvad-vpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
index 4ec37dc5b54f..4fa134dbf000 100644
--- a/pkgs/applications/networking/mullvad-vpn/default.nix
+++ b/pkgs/applications/networking/mullvad-vpn/default.nix
@@ -40,11 +40,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "mullvad-vpn";
-  version = "2019.10";
+  version = "2020.1";
 
   src = fetchurl {
     url = "https://www.mullvad.net/media/app/MullvadVPN-${version}_amd64.deb";
-    sha256 = "0nckbhfpf4r5l5h22jcv93b5i9y2sc8lhcaffsg2ld804h5ygbbq";
+    sha256 = "06369bf02dfec8c33413032ddbacc1c7df64b235cf1ccd23cf52402e9109e7ef";
   };
 
   nativeBuildInputs = [

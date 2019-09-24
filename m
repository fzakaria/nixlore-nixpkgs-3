From: "Mohamad Safadieh" <me@msafadieh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn 2019.7 -> 2019.8
Date: Tue, 24 Sep 2019 17:29:49 +0000
Message-ID: <69369.patch.93f9146188ff@nixpkgs.nixlore.dev>
In-Reply-To: <69369@nixpkgs.nixlore.dev>
References: <69369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69369/commits/93f9146188fff1f490db9ca208c80963d5f8c1b7
X-GitHub-Login: msafadieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mullvad-vpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
index b0786d742db7..110574035a68 100644
--- a/pkgs/applications/networking/mullvad-vpn/default.nix
+++ b/pkgs/applications/networking/mullvad-vpn/default.nix
@@ -40,11 +40,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "mullvad-vpn";
-  version = "2019.7";
+  version = "2019.8";
 
   src = fetchurl {
     url = "https://www.mullvad.net/media/app/MullvadVPN-${version}_amd64.deb";
-    sha256 = "1hjndcdkin98l6jv39r98zfw33qg0gnvlv8q80qsj5x36a19d4v9";
+    sha256 = "1f9a046f5345712495a3aac302d0d5f279e6badd95ef4abab2b03d7c91444c32";
   };
 
   nativeBuildInputs = [

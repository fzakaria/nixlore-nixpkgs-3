From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qgroundcontrol: 3.5.4 -> 3.5.5
Date: Fri, 18 Oct 2019 02:22:36 +0000
Message-ID: <71308.patch.72b19a60ec82@nixpkgs.nixlore.dev>
In-Reply-To: <71308@nixpkgs.nixlore.dev>
References: <71308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71308/commits/72b19a60ec8241d43f82829a5b975a9a7176537a
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/robotics/qgroundcontrol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/robotics/qgroundcontrol/default.nix b/pkgs/applications/science/robotics/qgroundcontrol/default.nix
index ce909574aedd..cbf7f4db8c41 100644
--- a/pkgs/applications/science/robotics/qgroundcontrol/default.nix
+++ b/pkgs/applications/science/robotics/qgroundcontrol/default.nix
@@ -7,7 +7,7 @@
 
 mkDerivation rec {
   pname = "qgroundcontrol";
-  version = "3.5.4";
+  version = "3.5.5";
 
   qtInputs = [
     qtbase qtcharts qtlocation qtserialport qtsvg qtquickcontrols2
@@ -59,7 +59,7 @@ mkDerivation rec {
   src = fetchgit {
     url = "https://github.com/mavlink/qgroundcontrol.git";
     rev = "v${version}";
-    sha256 = "1ja92zk2fr96r8lj2bs9498afxxhvl2sh6v6brdk3p4krjqbwl3s";
+    sha256 = "05zy6w9lwwh254wa8c6wysa67kk0flywcvipii9b1rmy47slflhs";
     fetchSubmodules = true;
   };
 

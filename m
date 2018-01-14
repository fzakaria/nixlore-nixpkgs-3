From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl-sdr: 0.5.3 -> 0.5.3-git
Date: Sun, 14 Jan 2018 05:50:43 +0000
Message-ID: <33849.patch.6fd775178e93@nixpkgs.nixlore.dev>
In-Reply-To: <33849@nixpkgs.nixlore.dev>
References: <33849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33849/commits/6fd775178e930322b04345b7ef051d6a07ea5689
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rtl-sdr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/rtl-sdr/default.nix b/pkgs/applications/misc/rtl-sdr/default.nix
index f1c3cbc55577..b92b779a89bd 100644
--- a/pkgs/applications/misc/rtl-sdr/default.nix
+++ b/pkgs/applications/misc/rtl-sdr/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "rtl-sdr-${version}";
-  version = "0.5.3";
+  version = "0.5.3-git";
 
   src = fetchgit {
     url = "git://git.osmocom.org/rtl-sdr.git";
-    rev = "refs/tags/v${version}";
-    sha256 = "1dh52xcvxkjb3mj80wlm20grz8cqf5wipx2ksi91ascz12b5pym6";
+    rev = "b04c2f9f035c5aede43d731e5d58e4725d2f8bb4";
+    sha256 = "1w71z74czp0a3655iv38zrhsh0l897rdsmisx6iii1rix2dswk57";
   };
 
   nativeBuildInputs = [ pkgconfig ];

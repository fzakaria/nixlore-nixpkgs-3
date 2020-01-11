From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] plasma5-discover: python -> python2
Date: Sat, 11 Jan 2020 23:13:32 +0000
Message-ID: <77535.patch.41c76bb9c40b@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/41c76bb9c40b5380dedf504a2a24e57cb9ce0f04
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/discover.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
index a859285e0789..db2e10db5219 100644
--- a/pkgs/desktops/plasma-5/discover.nix
+++ b/pkgs/desktops/plasma-5/discover.nix
@@ -1,6 +1,6 @@
 {
   mkDerivation,
-  extra-cmake-modules, gettext, kdoctools, python,
+  extra-cmake-modules, gettext, kdoctools, python2,
   appstream-qt, discount, flatpak, fwupd, ostree, packagekit-qt, pcre, utillinux,
   qtquickcontrols2,
   karchive, kconfig, kcrash, kdbusaddons, kdeclarative, kio, kirigami2, kitemmodels,
@@ -9,7 +9,7 @@
 
 mkDerivation {
   name = "discover";
-  nativeBuildInputs = [ extra-cmake-modules gettext kdoctools python ];
+  nativeBuildInputs = [ extra-cmake-modules gettext kdoctools python2 ];
   buildInputs = [
     # discount is needed for libmarkdown
     appstream-qt discount flatpak fwupd ostree packagekit-qt pcre utillinux

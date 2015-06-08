From: "hiberno" <mail@elfsechsundzwanzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-pass: bump to latest revision
Date: Mon, 08 Jun 2015 15:49:00 +0000
Message-ID: <8230.patch.d07373c632a7@nixpkgs.nixlore.dev>
In-Reply-To: <8230@nixpkgs.nixlore.dev>
References: <8230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8230/commits/d07373c632a7a6346ce15abcb154d7b8534f7616
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/pass.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/rofi/pass.nix b/pkgs/applications/misc/rofi/pass.nix
index c6b5666921c8..8a7382ae737a 100644
--- a/pkgs/applications/misc/rofi/pass.nix
+++ b/pkgs/applications/misc/rofi/pass.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "rofi-${version}";
-  version = "2015-05-29";
+  version = "2015-06-08";
 
   src = fetchgit {
     url = "https://github.com/carnager/rofi-pass";
-    rev = "92c26557ec4b0508c563d596291571bbef402899";
-    sha256 = "17k9jmmckqaw75i0qsay2gc8mrjrs6jjfwfxaggspj912sflmjng";
+    rev = "7e376b5ec64974c4e8478acf3ada8d111896f391";
+    sha256 = "1ywsxdgy5m63a2f5vd7np2f1qffz7y95z7s1gq5d87s8xd8myadl";
   };
 
   buildInputs = [ rofi wmctrl xprop xdotool ];

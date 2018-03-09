From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kipi-plugins: 5.2.0 -> 5.8.0
Date: Fri, 09 Mar 2018 04:58:52 +0000
Message-ID: <36603.patch.b5b55b050272@nixpkgs.nixlore.dev>
In-Reply-To: <36603@nixpkgs.nixlore.dev>
References: <36603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36603/commits/b5b55b05027224d90194d9e8679708e2e03e3282
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- Warning: no binary found that responded to help or version flags. (This warning appears even if the package isn't expected to have binaries.)
- found 5.8.0 with grep in /nix/store/iran6x1779a5xbmb8ifs86lc708i6y18-kipi-plugins-5.8.0
- found 5.8.0 in filename of file in /nix/store/iran6x1779a5xbmb8ifs86lc708i6y18-kipi-plugins-5.8.0
---
 pkgs/applications/graphics/kipi-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/kipi-plugins/default.nix b/pkgs/applications/graphics/kipi-plugins/default.nix
index d27fdb8b53be..05ff006a2bdb 100644
--- a/pkgs/applications/graphics/kipi-plugins/default.nix
+++ b/pkgs/applications/graphics/kipi-plugins/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   name    = "kipi-plugins-${version}";
-  version = "5.2.0";
+  version = "5.8.0";
 
   src = fetchurl {
     url = "http://download.kde.org/stable/digikam/digikam-${version}.tar.xz";
-    sha256 = "0q4j7iv20cxgfsr14qwzx05wbp2zkgc7cg2pi7ibcnwba70ky96g";
+    sha256 = "0vhw15bjpp18vn8h8pm8d50ddlc3shw7m9pvmh0xaad27k648jhr";
   };
 
   prePatch = ''

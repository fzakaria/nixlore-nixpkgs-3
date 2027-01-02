From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] quill-log: 14.1.0 -> 15.0.0
Date: Sat, 02 Jan 2027 12:20:09 +0000
Message-ID: <610525.patch.73c675361aea@nixpkgs.nixlore.dev>
In-Reply-To: <610525@nixpkgs.nixlore.dev>
References: <610525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610525/commits/73c675361aeaaa43498148101c384b8d3385b1ed
X-GitHub-Login: phntxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-log/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quill-log/package.nix b/pkgs/by-name/qu/quill-log/package.nix
index d3f011b516b9..b814eddef475 100644
--- a/pkgs/by-name/qu/quill-log/package.nix
+++ b/pkgs/by-name/qu/quill-log/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quill-log";
-  version = "14.1.0";
+  version = "15.0.0";
 
   src = fetchFromGitHub {
     owner = "odygrd";
     repo = "quill";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pCnaCzNggjIpm/UIBZ5X/p7HB59yaujaKwUPaBakWGA=";
+    hash = "sha256-KL9W/nO9wL8OQZKszcrhRIWGZtvtzT2RZoPLJpBw1Mo=";
   };
 
   nativeBuildInputs = [ cmake ];

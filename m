From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quill-log: 14.1.0 -> 15.0.0
Date: Sat, 02 Jan 2027 10:50:28 +0000
Message-ID: <610510.patch.9d64763a6076@nixpkgs.nixlore.dev>
In-Reply-To: <610510@nixpkgs.nixlore.dev>
References: <610510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610510/commits/9d64763a60768e77408d22c3e33c47de691afa8b
X-GitHub-Login: r-ryantm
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

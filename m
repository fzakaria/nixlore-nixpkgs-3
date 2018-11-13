From: "fuwa" <echowss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monero: 0.13.0.3 -> 0.13.0.4
Date: Tue, 13 Nov 2018 17:15:26 +0000
Message-ID: <50319.patch.40d7e12685eb@nixpkgs.nixlore.dev>
In-Reply-To: <50319@nixpkgs.nixlore.dev>
References: <50319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50319/commits/40d7e12685eb78e9f854fa52396281e8151224e6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/monero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/monero/default.nix b/pkgs/applications/altcoins/monero/default.nix
index e344f4d94bab..120bd4301515 100644
--- a/pkgs/applications/altcoins/monero/default.nix
+++ b/pkgs/applications/altcoins/monero/default.nix
@@ -11,12 +11,12 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name    = "monero-${version}";
-  version = "0.13.0.3";
+  version = "0.13.0.4";
 
   src = fetchgit {
     url    = "https://github.com/monero-project/monero.git";
     rev    = "v${version}";
-    sha256 = "03qx8y74zxnmabdi5r3a274pp8zvm3xhkdwi1xf5sb40vf4sfmwb";
+    sha256 = "1ambgakapijhsi1pd70vw8vvnlwa3nid944lqkbfq3wl25lmc70d";
   };
 
   nativeBuildInputs = [ cmake pkgconfig git ];

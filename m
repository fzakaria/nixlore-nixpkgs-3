From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfcrack: 0.21 -> 0.22
Date: Wed, 23 Dec 2026 00:47:31 +0000
Message-ID: <606224.patch.1d6b7edc37c0@nixpkgs.nixlore.dev>
In-Reply-To: <606224@nixpkgs.nixlore.dev>
References: <606224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606224/commits/1d6b7edc37c0f7235b405ef2fdb51f9b876838f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfcrack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcrack/package.nix b/pkgs/by-name/pd/pdfcrack/package.nix
index 9369fefa6cb5..ffc6cc775248 100644
--- a/pkgs/by-name/pd/pdfcrack/package.nix
+++ b/pkgs/by-name/pd/pdfcrack/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdfcrack";
-  version = "0.21";
+  version = "0.22";
 
   src = fetchurl {
     url = "mirror://sourceforge/pdfcrack/pdfcrack/pdfcrack-${finalAttrs.version}.tar.gz";
-    hash = "sha256-JvANSvy3C1g5BHvG9i5CUwc6xDe9tSbwHowEsiDpd2I=";
+    hash = "sha256-Ts+nUxgciKXqMW0gTfxQbpIKnWENteQn//N4NjlcOmc=";
   };
 
   installPhase = ''

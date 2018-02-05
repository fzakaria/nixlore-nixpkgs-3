From: "Varun Patro" <varun.kumar.patro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add 'varunpatro' as a maintainer.
Date: Mon, 05 Feb 2018 16:38:03 +0000
Message-ID: <34630.patch.e8f480fb6cc9@nixpkgs.nixlore.dev>
In-Reply-To: <34630@nixpkgs.nixlore.dev>
References: <34630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34630/commits/e8f480fb6cc9fbb286c640ed9d386e68ffb2ef42
X-GitHub-Login: varunpatro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/lsusb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/lsusb/default.nix b/pkgs/os-specific/darwin/lsusb/default.nix
index 5d05c1c90846..0b59ecb2299e 100644
--- a/pkgs/os-specific/darwin/lsusb/default.nix
+++ b/pkgs/os-specific/darwin/lsusb/default.nix
@@ -23,5 +23,6 @@ stdenv.mkDerivation rec {
     description = "lsusb command for Mac OS X";
     platforms = stdenv.lib.platforms.darwin;
     license = stdenv.lib.licenses.mit;
+    maintainers = [ stdenv.lib.maintainers.varunpatro ];
   };
 }

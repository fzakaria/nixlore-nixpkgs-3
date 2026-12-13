From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtail: 3.4.23 -> 3.5.2
Date: Sun, 13 Dec 2026 02:20:25 +0000
Message-ID: <601638.patch.c76be0b71efb@nixpkgs.nixlore.dev>
In-Reply-To: <601638@nixpkgs.nixlore.dev>
References: <601638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601638/commits/c76be0b71efb086e04543b3e90cf8d55664b2344
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mt/mtail/package.nix b/pkgs/by-name/mt/mtail/package.nix
index 4b1f892fc647..58be9aa37f6c 100644
--- a/pkgs/by-name/mt/mtail/package.nix
+++ b/pkgs/by-name/mt/mtail/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "mtail";
-  version = "3.4.23";
+  version = "3.5.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jaqx0r";
     repo = "mtail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xhHglNHNIs51Au79D0H1GG/EIuT6dJkbQT4dzcrGLsU=";
+    hash = "sha256-bxTY+j9yHEYUjOxA7DUcWtYSvdOzpNOrvWr4e+KkAgo=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-ktnNt/Rym+dPTula8RpDTLG5G4zfsgOvNWj/6Jf+PwY=";
+  vendorHash = "sha256-TsRA4n5cbLfki7MNAdvLFw/voH4YMuAN5Qj8ERYd4oY=";
 
   nativeBuildInputs = [
     gotools # goyacc

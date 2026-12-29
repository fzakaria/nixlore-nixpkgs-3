From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zutty: 0.18-unstable-2026-11-16 -> 0.20
Date: Tue, 29 Dec 2026 08:41:49 +0000
Message-ID: <608845.patch.66fa0265dca6@nixpkgs.nixlore.dev>
In-Reply-To: <608845@nixpkgs.nixlore.dev>
References: <608845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608845/commits/66fa0265dca643266a114973dbc8381a16270ec3
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zutty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zu/zutty/package.nix b/pkgs/by-name/zu/zutty/package.nix
index 3c93dde1f501..d16a9964db44 100644
--- a/pkgs/by-name/zu/zutty/package.nix
+++ b/pkgs/by-name/zu/zutty/package.nix
@@ -13,12 +13,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zutty";
-  version = "0.18-unstable-2026-11-16";
+  version = "0.20";
 
   src = fetchgit {
     url = "https://git.hq.sig7.se/zutty.git";
-    rev = "e19e0264eb6adf5f6205d324917d5a1a057c84a9";
-    hash = "sha256-3o3kXhGBwFDhi7VJdFgNGUCjDfdlPVvM2WyRMu/Jv40=";
+    rev = "fcd49a4cdc3782c46e8b7adda4bfc8480352fca5";
+    hash = "sha256-TLRAZyWBB7Vf1ipwYvatRGGlAXCKOqy6GHL0aGpDyHY=";
   };
 
   postPatch =

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddcutil: 3.0.2 -> 3.0.3
Date: Tue, 22 Dec 2026 01:08:27 +0000
Message-ID: <605794.patch.a4688c6e89d8@nixpkgs.nixlore.dev>
In-Reply-To: <605794@nixpkgs.nixlore.dev>
References: <605794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605794/commits/a4688c6e89d83e5175d1c3c3b6777a7dcb588820
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddcutil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddcutil/package.nix b/pkgs/by-name/dd/ddcutil/package.nix
index f5c7bc5e768b..80565d788f20 100644
--- a/pkgs/by-name/dd/ddcutil/package.nix
+++ b/pkgs/by-name/dd/ddcutil/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ddcutil";
-  version = "3.0.2";
+  version = "3.0.3";
 
   src = fetchurl {
     url = "https://www.ddcutil.com/tarballs/ddcutil-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Lrzwx17iHiL8wYbXPcOKLcTNeilqwf72bXQOeV2sgNk=";
+    hash = "sha256-RTjyQKFiqZel8Jsr9b6OL8SnllM9cLdXjfR/hrd5obI=";
   };
 
   nativeBuildInputs = [

From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vapoursynth-mvtools: 16 -> 17
Date: Mon, 31 Oct 2016 22:17:18 +0000
Message-ID: <20031.patch.2d16ff4dc7ec@nixpkgs.nixlore.dev>
In-Reply-To: <20031@nixpkgs.nixlore.dev>
References: <20031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20031/commits/2d16ff4dc7ecc9950a4e1f2bdf4a6af0c963fdd7
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vapoursynth-mvtools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vapoursynth-mvtools/default.nix b/pkgs/development/libraries/vapoursynth-mvtools/default.nix
index 0fb34e5953e7..8ae95bc942e5 100644
--- a/pkgs/development/libraries/vapoursynth-mvtools/default.nix
+++ b/pkgs/development/libraries/vapoursynth-mvtools/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   name = "vapoursynth-mvtools-${version}";
-  version = "16";
+  version = "17";
 
   src = fetchFromGitHub {
     owner = "dubhater";
     repo  = "vapoursynth-mvtools";
-    rev    = "48959b868c18fa8066502f957734cbd5fb9762a0";
-    sha256 = "15xpqvfzhv0kcf3gyghni4flazi1mmj2iy6zw5834phqr52yg07z";
+    rev    = "a2f5607420af8b8e76c0a6a06a517649bfa2c187";
+    sha256 = "06nq46jjyfpv74i27w2m6j64avs6shl99mk601m5h5mmdgm2mvcg";
   };
 
   buildInputs = [

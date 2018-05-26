From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nvidia-texture-tools: unstable-2019-08-10 -> unstable-2019-10-27
Date: Sat, 26 May 2018 19:03:54 +0000
Message-ID: <41109.patch.bc47fb78a65b@nixpkgs.nixlore.dev>
In-Reply-To: <41109@nixpkgs.nixlore.dev>
References: <41109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41109/commits/bc47fb78a65bb2817443e6998ac4ee5fffc2e202
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nvidia-texture-tools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nvidia-texture-tools/default.nix b/pkgs/development/libraries/nvidia-texture-tools/default.nix
index 9ff7a860927d..565e05303634 100644
--- a/pkgs/development/libraries/nvidia-texture-tools/default.nix
+++ b/pkgs/development/libraries/nvidia-texture-tools/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "nvidia-texture-tools-${version}";
-  version = "unstable-2019-08-10";
+  version = "unstable-2019-10-27";
 
   src = fetchFromGitHub {
     owner = "castano";
     repo = "nvidia-texture-tools";
-    rev = "662d223626185f7c6c7e0d822a4796a691acc05a";
-    sha256 = "0s598qzcfnbw18vp4rha96hpar7j9mml7w6swzmvkk8pdlgrwsn5";
+    rev = "a131e4c6b0b7c9c73ccc3c9e6f1c7e165be86bcc";
+    sha256 = "1qzyr3ib5dpxyq1y33lq02qv4cww075sm9bm4f651d34q5x38sk3";
   };
 
   nativeBuildInputs = [ cmake ];

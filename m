From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/50] gnss-sdr: remove .dev usage in buildInputs
Date: Sun, 05 Apr 2020 21:49:37 +0000
Message-ID: <84401.patch.bf5b38e9253e@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/bf5b38e9253e9a7d6f3d8563601d1ee7a6fdfc3d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnss-sdr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnss-sdr/default.nix b/pkgs/applications/radio/gnss-sdr/default.nix
index dcec454694a7..e65c0492bf03 100644
--- a/pkgs/applications/radio/gnss-sdr/default.nix
+++ b/pkgs/applications/radio/gnss-sdr/default.nix
@@ -31,11 +31,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     armadillo
-    boost.dev
+    boost
     cmake
     glog
     gmock
-    openssl.dev
+    openssl
     gflags
     gnuradio
     orc

From: "Scott Hamilton" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zxing-cpp-unstable: Applying controversial naming and versionning convention
Date: Mon, 18 May 2020 12:47:19 +0000
Message-ID: <88065.patch.23285b04ab7f@nixpkgs.nixlore.dev>
In-Reply-To: <88065@nixpkgs.nixlore.dev>
References: <88065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88065/commits/23285b04ab7f0a19ae3532b8317b13773f649be6
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/zxing-cpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/zxing-cpp/default.nix b/pkgs/tools/graphics/zxing-cpp/default.nix
index 05c2451f0814..76713c88dc6b 100644
--- a/pkgs/tools/graphics/zxing-cpp/default.nix
+++ b/pkgs/tools/graphics/zxing-cpp/default.nix
@@ -7,8 +7,8 @@
 }:
 stdenv.mkDerivation rec {
 
-  pname = "zxing-cpp";
-  version = "0.0";
+  pname = "zxing-cpp-unstable";
+  version = "2020-03-20";
 
   src = fetchFromGitHub {
     owner = "glassechidna";

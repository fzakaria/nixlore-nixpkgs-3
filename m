From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencl-headers: 2026.05.29 -> 2026.12.21
Date: Wed, 23 Dec 2026 14:27:48 +0000
Message-ID: <606436.patch.e138cb47f2b8@nixpkgs.nixlore.dev>
In-Reply-To: <606436@nixpkgs.nixlore.dev>
References: <606436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606436/commits/e138cb47f2b8f39e436f3a96862dad709f9d6e68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-headers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencl-headers/package.nix b/pkgs/by-name/op/opencl-headers/package.nix
index 52082350a991..cf053cf62a2f 100644
--- a/pkgs/by-name/op/opencl-headers/package.nix
+++ b/pkgs/by-name/op/opencl-headers/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencl-headers";
-  version = "2026.05.29";
+  version = "2026.12.21";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-Headers";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-qL8lFtjj+rYTsNz9RALx3pIlugAkcwclbGW7VIiijXk=";
+    sha256 = "sha256-tcN4xo/Es69uVBuGh0mDslPHJ/RpTzQBubK5cY87/og=";
   };
 
   nativeBuildInputs = [ cmake ];

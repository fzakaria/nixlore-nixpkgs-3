From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencl-clhpp: 2026.05.29 -> 2026.12.21
Date: Wed, 23 Dec 2026 13:49:04 +0000
Message-ID: <606409.patch.31676b1d8749@nixpkgs.nixlore.dev>
In-Reply-To: <606409@nixpkgs.nixlore.dev>
References: <606409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606409/commits/31676b1d874918322d25dc0a6d733939e3f0f929
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-clhpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencl-clhpp/package.nix b/pkgs/by-name/op/opencl-clhpp/package.nix
index 0ef6776ff350..32535f4b4402 100644
--- a/pkgs/by-name/op/opencl-clhpp/package.nix
+++ b/pkgs/by-name/op/opencl-clhpp/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencl-clhpp";
-  version = "2026.05.29";
+  version = "2026.12.21";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-CLHPP";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    sha256 = "sha256-VrI6cufrIXUizV2exKnQ5B1zjKzWsX5imp3ON39BkSw=";
+    sha256 = "sha256-6tR+Btf1LgDxlFsBtvo/mt0dwrJ4+ciKckT4EHEsn7M=";
   };
 
   nativeBuildInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metapac: 0.10.3 -> 0.10.4
Date: Thu, 31 Dec 2026 12:53:50 +0000
Message-ID: <609805.patch.5cbbb1d81e39@nixpkgs.nixlore.dev>
In-Reply-To: <609805@nixpkgs.nixlore.dev>
References: <609805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609805/commits/5cbbb1d81e39635ea2f6e5f30a58390e1d4a857b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metapac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/metapac/package.nix b/pkgs/by-name/me/metapac/package.nix
index dd0f84d5b376..7a15275bb255 100644
--- a/pkgs/by-name/me/metapac/package.nix
+++ b/pkgs/by-name/me/metapac/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "metapac";
-  version = "0.10.3";
+  version = "0.10.4";
 
   src = fetchFromGitHub {
     owner = "ripytide";
     repo = "metapac";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9bJpir6J0TctaAOBE/oVsDhpNu6JemwunjJWpQEiw1Q=";
+    hash = "sha256-vYkgAW/AMv8VqW9/1DSqvtbjbL7ok8ZSPb66M7Xc5Oo=";
   };
 
-  cargoHash = "sha256-vsBTjXz10Xk4SCUzni9sgDpc4Cddlnc5kn6lJaNy8Y0=";
+  cargoHash = "sha256-lRT8EqilXoTKl5SMId0L1Z+R5xsb/hoCJQenjjI1yyc=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;

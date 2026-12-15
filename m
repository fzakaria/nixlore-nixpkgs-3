From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: 1.34.0 -> 1.35.0
Date: Tue, 15 Dec 2026 08:53:21 +0000
Message-ID: <602695.patch.f59236683cc5@nixpkgs.nixlore.dev>
In-Reply-To: <602695@nixpkgs.nixlore.dev>
References: <602695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602695/commits/f59236683cc58da4ad8b24b9ea83e0d6dc7115cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/cudnn-frontend/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index f29e81e8a8ae..87561a1d996b 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.34.0";
+  version = "1.35.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SSerRbEFy+f1Z5sMY3XOgwnjmtv1iOo0VIEiXSnSAyA=";
+    hash = "sha256-JWxkTtUkGD27POWbOZZ9l4edtY1b6lgn6ATxuGcJYpo=";
   };
 
   # nlohmann_json should be the only vendored dependency.

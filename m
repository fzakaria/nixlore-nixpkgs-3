From: "Francesco Gazzetta" <francygazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jl: 0.0.4 -> 0.0.5
Date: Thu, 31 May 2018 16:11:51 +0000
Message-ID: <41319.patch.33b1180d1573@nixpkgs.nixlore.dev>
In-Reply-To: <41319@nixpkgs.nixlore.dev>
References: <41319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41319/commits/33b1180d1573a05a809f37d654cfa297d01151bf
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/jl/default.nix b/pkgs/development/tools/jl/default.nix
index ea6214284582..6ab331ebc6a3 100644
--- a/pkgs/development/tools/jl/default.nix
+++ b/pkgs/development/tools/jl/default.nix
@@ -5,12 +5,12 @@
 }:
 mkDerivation rec {
   pname = "jl";
-  version = "0.0.4";
+  version = "0.0.5";
   src = fetchFromGitHub {
     owner = "chrisdone";
     repo = "jl";
     rev = "v${version}";
-    sha256 = "0wsdfj4m729q0kjpkn0ywpncdhvpvvprd4rh45vcg6kjw20krm3r";
+    sha256 = "1hlnwsl4cj0l4x8dxwda2fcnk789cwlphl9gv9cfrivl43mgkgar";
   };
   isLibrary = true;
   isExecutable = true;

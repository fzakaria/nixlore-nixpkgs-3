From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpc: 5.0.0 -> 5.1.0
Date: Thu, 31 Dec 2026 20:20:05 +0000
Message-ID: <609937.patch.5b3a233da0d3@nixpkgs.nixlore.dev>
In-Reply-To: <609937@nixpkgs.nixlore.dev>
References: <609937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609937/commits/5b3a233da0d3f6adb6f90f548582614437e1c4bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cpc/package.nix b/pkgs/by-name/cp/cpc/package.nix
index 74fc0fcb57f3..cdadaf2f576a 100644
--- a/pkgs/by-name/cp/cpc/package.nix
+++ b/pkgs/by-name/cp/cpc/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cpc";
-  version = "5.0.0";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "kasper9n";
     repo = "cpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-reaKxnWGg3lIUFjCRwaX4HMb+f8371OFKffpBWR48w0=";
+    hash = "sha256-468bRdyFtysq4y0TtXkoqNi+B6eMtgS7sVQGdH6r02o=";
   };
 
-  cargoHash = "sha256-DlxJolTdEqeoczIY0utECw1Xjn0LlyMBo6vLwCYhTjA=";
+  cargoHash = "sha256-jiskOOwicCI21ONOfeCRhbc1MEiWy56qJc0m22Yse1g=";
 
   nativeBuildInputs = [ pkg-config ];
 

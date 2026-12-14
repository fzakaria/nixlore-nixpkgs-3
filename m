From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxigraph: 0.5.11 -> 0.5.14
Date: Mon, 14 Dec 2026 16:16:25 +0000
Message-ID: <602372.patch.a5cf2d0b6198@nixpkgs.nixlore.dev>
In-Reply-To: <602372@nixpkgs.nixlore.dev>
References: <602372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602372/commits/a5cf2d0b61989238c78a32313205c55935a2e22a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxigraph/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
index 7b0234d43853..d4512e897285 100644
--- a/pkgs/by-name/ox/oxigraph/package.nix
+++ b/pkgs/by-name/ox/oxigraph/package.nix
@@ -14,17 +14,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxigraph";
-  version = "0.5.11";
+  version = "0.5.14";
 
   src = fetchFromGitHub {
     owner = "oxigraph";
     repo = "oxigraph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eeLs92CqiijIrBwGGNmyDvAGVZASyT33XOX3/G90yAA=";
+    hash = "sha256-Kg9n9d1tdZN6cZEVZcQl34IyU3jPITKhUpFupJM2EDQ=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-2+GTh77DDlCJGWRWUPZhSgD5l5VPu/N3JJ/4FaNUpUc=";
+  cargoHash = "sha256-gxs9u81mfw5KD742c2xKa0SEWMJcsI2vKPN4z+o61A4=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook

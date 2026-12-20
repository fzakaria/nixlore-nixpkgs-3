From: "vimlinuz" <vimlinuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mdwatch: 0.2.9 -> 0.2.10
Date: Sun, 20 Dec 2026 16:17:50 +0000
Message-ID: <605110.patch.230915b63d22@nixpkgs.nixlore.dev>
In-Reply-To: <605110@nixpkgs.nixlore.dev>
References: <605110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605110/commits/230915b63d227b73b130d70458fd921e513b1bf2
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220161750.LqOKocFJovt1FLLXokp6zCPklYsiLppAAWhvo6m9DDQ@z>

---
 pkgs/by-name/md/mdwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdwatch/package.nix b/pkgs/by-name/md/mdwatch/package.nix
index ee5c2e134dfc..0caaa6271d12 100644
--- a/pkgs/by-name/md/mdwatch/package.nix
+++ b/pkgs/by-name/md/mdwatch/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdwatch";
-  version = "0.2.9";
+  version = "0.2.10";
 
   src = fetchFromGitHub {
     owner = "vimlinuz";
     repo = "mdwatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-khChL3VNFzbcl7Lw6PJnMESYAL2JWO6AAvq7t5SVDlg=";
+    hash = "sha256-8JsOy1grGuKfxsvr4+SIl8XZiGiGji1vseeJibn2NhU=";
   };
 
-  cargoHash = "sha256-OBknkfnzewil/jKZJEZKAar+QD8h3whw1E4ncAtR99U=";
+  cargoHash = "sha256-Rgha1Gxgnv4AryaFhU+EQ9AtkBUXFRlMcWU9M1hTYbs=";
 
   nativeBuildInputs = [ pkg-config ];
 

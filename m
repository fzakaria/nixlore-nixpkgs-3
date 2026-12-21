From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-vault: 1.4.0 -> 1.4.1
Date: Mon, 21 Dec 2026 00:34:55 +0000
Message-ID: <605277.patch.cc721b1e0e9c@nixpkgs.nixlore.dev>
In-Reply-To: <605277@nixpkgs.nixlore.dev>
References: <605277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605277/commits/cc721b1e0e9cd07ee4ff69f622953031ef6ce546
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-vault/package.nix b/pkgs/by-name/ss/ssh-vault/package.nix
index ee0d3554e567..9cecca18cf35 100644
--- a/pkgs/by-name/ss/ssh-vault/package.nix
+++ b/pkgs/by-name/ss/ssh-vault/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ssh-vault";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "ssh-vault";
     repo = "ssh-vault";
     tag = finalAttrs.version;
-    hash = "sha256-XQfArKG2gxK4+Mg++MdNZZgoAP7bv7NlhcWt/8oQ18M=";
+    hash = "sha256-m7nDZ71j4oL18JGuFGImFI9M365E2aJcmP61oRe8UFk=";
   };
 
-  cargoHash = "sha256-JIThLc0gUQaLsMWT28Numow2u1+xOzATZ3jj8CVsxjo=";
+  cargoHash = "sha256-pcX/RkTJRftyrR3N5XjP4sOiq23sWEExamku3D+EwEE=";
 
   nativeBuildInputs = [ pkg-config ];
 

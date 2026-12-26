From: "Bao Trinh" <bao@baodtrinh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-patina: 1.12.0 -> 1.13.0
Date: Sat, 26 Dec 2026 21:46:56 +0000
Message-ID: <607786.patch.e144d2d0807b@nixpkgs.nixlore.dev>
In-Reply-To: <607786@nixpkgs.nixlore.dev>
References: <607786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607786/commits/e144d2d0807b442034de7a8b67ba291007a56a5b
X-GitHub-Login: baodrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-patina/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-patina/package.nix b/pkgs/by-name/zs/zsh-patina/package.nix
index dee427eb10f3..2f4f9c526afa 100644
--- a/pkgs/by-name/zs/zsh-patina/package.nix
+++ b/pkgs/by-name/zs/zsh-patina/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zsh-patina";
-  version = "1.12.0";
+  version = "1.13.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "michel-kraemer";
     repo = "zsh-patina";
     tag = finalAttrs.version;
-    hash = "sha256-QJEGV/kJJUhDnISl5SU4uX1hpHlrdb0Ibax5RnuqYIE=";
+    hash = "sha256-MGmGzS+9fJEV0rjTis6ukj3gMihKfeEdN+8b/2MZxp4=";
   };
 
-  cargoHash = "sha256-RDmNKWDV+IyP9pcWHhAef4JEq3mGIEPCQx5enZ0iF6E=";
+  cargoHash = "sha256-I9S6dagH3ROKkXl2HE/A+t/CKGyUx7ReijPYjnyxEzo=";
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = ''

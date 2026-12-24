From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.6.1 -> 0.6.2
Date: Thu, 24 Dec 2026 01:57:44 +0000
Message-ID: <606740.patch.cd23ada82421@nixpkgs.nixlore.dev>
In-Reply-To: <606740@nixpkgs.nixlore.dev>
References: <606740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606740/commits/cd23ada82421f9ccee59b12515ff76834f9dc1e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 16f5ef9b6d26..28d2240511f7 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.6.1";
+  version = "0.6.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eZ/XmhoMFfL6gw1xpgGb4v5vPGDzw/Lzfs9AgdqEuzY=";
+    hash = "sha256-gPv9mjVWp/Um4j/lmTmHA2Fi7TyBO7VxmueSeftRWT0=";
   };
 
-  cargoHash = "sha256-X0GIMyzR93GU5camSrf52JD/C8h3PztDutJBIxXkCaQ=";
+  cargoHash = "sha256-XzuSZ3xZnq+t6YfmQIl23vM0NN3xfvrEJ4YCiE00vFI=";
 
   nativeBuildInputs = [
     installShellFiles

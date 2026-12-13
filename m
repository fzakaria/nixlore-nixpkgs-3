From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway: 5.77.1 -> 5.91.2
Date: Sun, 13 Dec 2026 04:55:04 +0000
Message-ID: <601681.patch.f519fe68a358@nixpkgs.nixlore.dev>
In-Reply-To: <601681@nixpkgs.nixlore.dev>
References: <601681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601681/commits/f519fe68a358ec8acb6e44175781f3386575b03b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway/package.nix b/pkgs/by-name/ra/railway/package.nix
index b3a133b6b5fb..ea6a46804674 100644
--- a/pkgs/by-name/ra/railway/package.nix
+++ b/pkgs/by-name/ra/railway/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "railway";
-  version = "5.77.1";
+  version = "5.91.2";
 
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-U2IXTT8ckQHM5ObOqugLwP80eZ0ba0BlH5t/uTNjVes=";
+    hash = "sha256-SSFOidSLE/hCzu/1FfAHAvUmq6A0eKK7/6Y+IHsWW8U=";
   };
 
-  cargoHash = "sha256-Rs5IFVFUG1s6eJaqh4CliWSTxgHkQQKDJxkP87m5MdE=";
+  cargoHash = "sha256-sUirKa9I+vGJhqSpIlbGZEozSpo1GEVgQCy+LtfKqJQ=";
 
   nativeBuildInputs = [
     pkg-config

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmg-wayland: 0.9.1 -> 0.9.2
Date: Sat, 26 Dec 2026 05:11:55 +0000
Message-ID: <607521.patch.725796d8fec4@nixpkgs.nixlore.dev>
In-Reply-To: <607521@nixpkgs.nixlore.dev>
References: <607521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607521/commits/725796d8fec430de45600694824cc333316a6aae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index 425fd65d78b2..1bfa65cc3746 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rmg";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "Rosalie241";
     repo = "RMG";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fp9++r5Z3UgvrR6Ts0ysSNsXPOetYn5vPIYuKx2T8g0=";
+    hash = "sha256-MR0OaqT8s1rhs+b1eV0777Or1ZCpFtLJW8b0tD93Ljs=";
   };
 
   nativeBuildInputs = [

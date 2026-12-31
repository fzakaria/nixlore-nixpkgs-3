From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jags: 5.0.2 -> 5.0.3
Date: Thu, 31 Dec 2026 13:14:29 +0000
Message-ID: <609815.patch.84cc11d250cc@nixpkgs.nixlore.dev>
In-Reply-To: <609815@nixpkgs.nixlore.dev>
References: <609815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609815/commits/84cc11d250cc0bc10c3dbb80a847c11bd939d9a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jags/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jags/package.nix b/pkgs/by-name/ja/jags/package.nix
index bc6cffed2e7d..a8e7956b9b29 100644
--- a/pkgs/by-name/ja/jags/package.nix
+++ b/pkgs/by-name/ja/jags/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "JAGS";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/mcmc-jags/JAGS-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-gBQ+I/xv7KAdTM5ED9j2qoZaAzM+02uvngzjCo+eOuo=";
+    sha256 = "sha256-AIr270e8DkQH/AOPJfd9y4wvxWH5PNVm8KdBHqtfAKI=";
   };
 
   nativeBuildInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: 5.14.2 -> 6.0.1
Date: Wed, 25 Nov 2026 18:22:09 +0000
Message-ID: <593211.patch.2e0286fb81fa@nixpkgs.nixlore.dev>
In-Reply-To: <593211@nixpkgs.nixlore.dev>
References: <593211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593211/commits/2e0286fb81fa600bfbe189ba483b03df53aafe89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 7d4f60f93065..a36aef9793f5 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
-  version = "5.14.2";
+  version = "6.0.1";
 
   src = fetchurl {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dpmCFjwWd8/SNJDyDa/7qm0NObMoRDmdv7rLokV/77c=";
+    hash = "sha256-XInuxIDDaAF0txg0E0ITL3RxsA4fj34jg3z5scemq1A=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

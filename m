From: "schrobingus" <brent.monning.jr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macmon: 0.12.0 -> 0.13.0
Date: Wed, 30 Dec 2026 18:36:33 +0000
Message-ID: <609528.patch.293d1b71f76c@nixpkgs.nixlore.dev>
In-Reply-To: <609528@nixpkgs.nixlore.dev>
References: <609528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609528/commits/293d1b71f76c1aace4d119d28aeab9ca282a9522
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macmon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/macmon/package.nix b/pkgs/by-name/ma/macmon/package.nix
index 4d0d2b6f9848..5d370d8f3cf1 100644
--- a/pkgs/by-name/ma/macmon/package.nix
+++ b/pkgs/by-name/ma/macmon/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "macmon";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "vladkens";
     repo = "macmon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Mzt4Lmo5VW4K7q/C1+XX7gueq8kN1V11tHmgF18jCk=";
+    hash = "sha256-c5p26gcK+AaZcnseU02h9Kynz4xPlvNt+fyPH1bMEDg=";
   };
 
-  cargoHash = "sha256-SlSMymT5c4OaXXcYMEfOnxn3GelEOznnFTi6ihTLqC4=";
+  cargoHash = "sha256-OL47LMVw1tSY5nbUF600pgiDNk+zqy9RUlfgVxX+pbY=";
 
   checkFlags = [
     # Read launchd through /bin/ps, which is unavailable in the sandbox

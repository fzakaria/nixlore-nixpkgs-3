From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spire: 1.16.0 -> 1.16.1
Date: Mon, 14 Dec 2026 19:42:10 +0000
Message-ID: <602443.patch.3a1ac836cf6e@nixpkgs.nixlore.dev>
In-Reply-To: <602443@nixpkgs.nixlore.dev>
References: <602443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602443/commits/3a1ac836cf6e045457c1edabd8201c7597c6462d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spire/package.nix b/pkgs/by-name/sp/spire/package.nix
index 551c4c1bedaa..b3754c96e295 100644
--- a/pkgs/by-name/sp/spire/package.nix
+++ b/pkgs/by-name/sp/spire/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "spire";
-  version = "1.16.0";
+  version = "1.16.1";
 
   outputs = [
     "out"
@@ -21,12 +21,12 @@ buildGoModule (finalAttrs: {
     owner = "spiffe";
     repo = "spire";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-tZZNekIoik4BXi+xAcsg+Sxuw0QSI1RpmdYWTmUvOlk=";
+    sha256 = "sha256-PSeKswsfOSV64MNU/DLA7Emazm5DRcg88U/8E4K5M7Y=";
   };
 
   # Needed for github.co/google/go-tpm-tools/simulator  which contains non-go files that `go mod vendor` strips
   proxyVendor = true;
-  vendorHash = "sha256-h4NVzDZFypZbBM4WIh6bRTRe0gs0H6FDsGCdgDBlii8=";
+  vendorHash = "sha256-0zgePU3En/uKDG/RaiZEZeMML5T0nOb1+Cs/zOn30Ik=";
 
   buildInputs = [ openssl ];
 

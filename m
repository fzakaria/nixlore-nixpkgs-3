From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejsonkms: 0.4.1 -> 0.5.0
Date: Sun, 27 Dec 2026 15:18:35 +0000
Message-ID: <608096.patch.edd6b905cee1@nixpkgs.nixlore.dev>
In-Reply-To: <608096@nixpkgs.nixlore.dev>
References: <608096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608096/commits/edd6b905cee1a6ba5fbdc9ddb705584d7700703b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejsonkms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ej/ejsonkms/package.nix b/pkgs/by-name/ej/ejsonkms/package.nix
index 3665e75cced3..b8fa40974180 100644
--- a/pkgs/by-name/ej/ejsonkms/package.nix
+++ b/pkgs/by-name/ej/ejsonkms/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ejsonkms";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "envato";
     repo = "ejsonkms";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-duqdbGxndB9qRCG9ys8rvRA42kMzzec+5TdqVMmptQ4=";
+    hash = "sha256-EKt9T+p3jDaS1cCyPQ91HDDh/CMYHbALiNozsO3AGGU=";
   };
 
-  vendorHash = "sha256-ar/nSS1ouo5a6QR+9veCHZ0XZsjb1dWAJwpam4MMbts=";
+  vendorHash = "sha256-uMoEDM2Ni6PluEvj0BhbMPFU1C+FQmM1ovI0UNTyAmI=";
 
   ldflags = [
     "-X main.version=v${finalAttrs.version}"

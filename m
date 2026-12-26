From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakatime-cli: 2.28.4 -> 2.28.5
Date: Sat, 26 Dec 2026 03:48:18 +0000
Message-ID: <607494.patch.7ca7f8f17db1@nixpkgs.nixlore.dev>
In-Reply-To: <607494@nixpkgs.nixlore.dev>
References: <607494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607494/commits/7ca7f8f17db1fab46b9048eeeaa6bf753fe5a677
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wakatime-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wakatime-cli/package.nix b/pkgs/by-name/wa/wakatime-cli/package.nix
index c5e180453f2d..92f34deaef93 100644
--- a/pkgs/by-name/wa/wakatime-cli/package.nix
+++ b/pkgs/by-name/wa/wakatime-cli/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "wakatime-cli";
-  version = "2.28.4";
+  version = "2.28.5";
 
   src = fetchFromGitHub {
     owner = "wakatime";
     repo = "wakatime-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HkLeRuhIcOnX7ZW3YwYYPQH9Rujb60UjczztNurLS3I=";
+    hash = "sha256-70ePryWSuS8LbKfeuAG+SiDnDtffA6BzXPFbsKkZfZk=";
   };
 
-  vendorHash = "sha256-ElSlITp0zD77nn2afNeAn/Dn17je+hyKD+mCLevBZGE=";
+  vendorHash = "sha256-8D1WHX5u6cZjjGiUBs9xIEe8QLWcHO0Zt7KmqXYUaQ0=";
 
   ldflags = [
     "-s"

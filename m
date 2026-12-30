From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usque: 4.2.1 -> 5.0.0
Date: Wed, 30 Dec 2026 10:27:49 +0000
Message-ID: <609380.patch.747926c79ff7@nixpkgs.nixlore.dev>
In-Reply-To: <609380@nixpkgs.nixlore.dev>
References: <609380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609380/commits/747926c79ff7dcb8fe0d4aa5d17cd00729ab983a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usque/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
index 0a954085ecc2..c8046db76214 100644
--- a/pkgs/by-name/us/usque/package.nix
+++ b/pkgs/by-name/us/usque/package.nix
@@ -10,15 +10,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "usque";
-  version = "4.2.1";
+  version = "5.0.0";
   src = fetchFromGitHub {
     owner = "Diniboy1123";
     repo = "usque";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aUAji41gVsRs47IDtLAinxUZsZjTQvO/SMWe5GdmJLw=";
+    hash = "sha256-aeqNfYKSKlQbwcZUEdzsl8u6vFHBOe5QNh/FIS0D+DM=";
   };
 
-  vendorHash = "sha256-XvbH6w0po2piUwuHTRxGbqwoKEOl2nLp0VnXONOvA14=";
+  vendorHash = "sha256-R+sRSt5JygU1JTfGW96Yw7eu0x5IJxDbfpbNmuIPXZ4=";
 
   ldflags = [
     "-s"

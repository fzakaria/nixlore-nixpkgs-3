From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-direnv: 3.2.0 -> 4.0.0
Date: Tue, 22 Dec 2026 16:07:31 +0000
Message-ID: <606017.patch.f4fad46c5e39@nixpkgs.nixlore.dev>
In-Reply-To: <606017@nixpkgs.nixlore.dev>
References: <606017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606017/commits/f4fad46c5e39f6d35598217ee632c585cfd4bf75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-direnv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-direnv/package.nix b/pkgs/by-name/ni/nix-direnv/package.nix
index a52ca907e8f4..b57568b3e456 100644
--- a/pkgs/by-name/ni/nix-direnv/package.nix
+++ b/pkgs/by-name/ni/nix-direnv/package.nix
@@ -9,13 +9,13 @@
 
 resholve.mkDerivation (finalAttrs: {
   pname = "nix-direnv";
-  version = "3.2.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nix-direnv";
     tag = finalAttrs.version;
-    hash = "sha256-dNJeSRuuqA2avtLpTse7mTTmnYdVnC5BxRsofuLXiqE=";
+    hash = "sha256-ERJUdGOXMI1LWmmEzhENoB98qaOlGB2BgHo/Mzd3/1s=";
   };
 
   installPhase = ''

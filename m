From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-lc: add RossSmyth as maintainer
Date: Mon, 21 Dec 2026 16:35:20 +0000
Message-ID: <605607.patch.3114bf5c5b19@nixpkgs.nixlore.dev>
In-Reply-To: <605607@nixpkgs.nixlore.dev>
References: <605607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605607/commits/3114bf5c5b190c417b9ba5d6fe0b2bc90120e986
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/NixOS/nixpkgs/pull/605607#issuecomment-7926284228
---
 pkgs/by-name/aw/aws-lc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 702903cadbf4..670f4a17bddf 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -160,7 +160,10 @@ stdenv.mkDerivation (finalAttrs: {
         isc
       ];
     mainProgram = "aws-lc-bssl";
-    maintainers = with lib.maintainers; [ whispersofthedawn ];
+    maintainers = with lib.maintainers; [
+      RossSmyth
+      whispersofthedawn
+    ];
     pkgConfigModules = [
       "aws-lc"
       "libcrypto-awslc"

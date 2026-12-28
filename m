From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waytrogen: fix formatting
Date: Mon, 28 Dec 2026 10:32:22 +0000
Message-ID: <608410.patch.9be34a0c32af@nixpkgs.nixlore.dev>
In-Reply-To: <608410@nixpkgs.nixlore.dev>
References: <608410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608410/commits/9be34a0c32af71c579218df4812e2e99123e9e41
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytrogen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
index 8b5b59f3af49..96b9cbd82d5e 100644
--- a/pkgs/by-name/wa/waytrogen/package.nix
+++ b/pkgs/by-name/wa/waytrogen/package.nix
@@ -46,8 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5XgajiMJpiy7OzsrrsKwxC4dstvSj5JDU3Iw0zOnfMM=";
   };
   postPatch = ''
-  substituteInPlace src/meson.build \
-  --replace-fail "'target' / 'completions'" "'target' / 'release' / 'completions'"
+    substituteInPlace src/meson.build \
+    --replace-fail "'target' / 'completions'" "'target' / 'release' / 'completions'"
   '';
 
   nativeBuildInputs = [

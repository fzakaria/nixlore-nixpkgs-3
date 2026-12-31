From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavemon: 0.9.7 -> 0.9.8
Date: Thu, 31 Dec 2026 13:06:06 +0000
Message-ID: <609810.patch.b9ab25979bf8@nixpkgs.nixlore.dev>
In-Reply-To: <609810@nixpkgs.nixlore.dev>
References: <609810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609810/commits/b9ab25979bf83772aa1c0dc784af65793bc04df4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wavemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wavemon/package.nix b/pkgs/by-name/wa/wavemon/package.nix
index 6e0373d951a0..38e8d6cfd160 100644
--- a/pkgs/by-name/wa/wavemon/package.nix
+++ b/pkgs/by-name/wa/wavemon/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wavemon";
-  version = "0.9.7";
+  version = "0.9.8";
 
   src = fetchFromGitHub {
     owner = "uoaerg";
     repo = "wavemon";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-PLdlh9xs0bROShpFESvRYy78Hig4/rZ8MkQ4LMcgXTg=";
+    sha256 = "sha256-vidNw6f8rXvtLuBSrMJ5FLPYI2Lb7aQMH3rzzijDbUA=";
   };
 
   nativeBuildInputs = [

From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] vimPlugins.astrocore: 4.0.1 -> 4.0.3
Date: Thu, 17 Dec 2026 10:39:38 +0000
Message-ID: <603633.patch.d738c02cba11@nixpkgs.nixlore.dev>
In-Reply-To: <603633@nixpkgs.nixlore.dev>
References: <603633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603633/commits/d738c02cba119f9509c9a6a327597c08f0d6d5f6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AstroNvim/astrocore/releases/tag/v4.0.3
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b16e9210ccff..42d6e6a46d0b 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1079,12 +1079,12 @@ final: prev: {
 
   astrocore = buildVimPlugin {
     pname = "astrocore";
-    version = "4.0.1";
+    version = "4.0.3";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astrocore";
-      tag = "v4.0.1";
-      hash = "sha256-p62VQeReyPM2nqZ78yuCPVdDGcS2N4a3tUDyOdC3xb4=";
+      tag = "v4.0.3";
+      hash = "sha256-gBzmtAODVR8wzBj+8EoKYEQnFbECmCkYP5s7cpeDcVY=";
     };
     meta.homepage = "https://github.com/AstroNvim/astrocore/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";

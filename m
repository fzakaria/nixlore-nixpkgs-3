From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] vimPlugins.crates-nvim: 0.7.1-unstable-2026-12-20 -> 0.8.0
Date: Fri, 01 Jan 2027 23:22:47 +0000
Message-ID: <610352.patch.3d64ed3597ae@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/3d64ed3597aeb9ff512dabc52f54070ff2d1c916
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 630fadeebbec..2302a033b0e5 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4354,12 +4354,12 @@ final: prev: {
 
   crates-nvim = buildVimPlugin {
     pname = "crates.nvim";
-    version = "0.7.1-unstable-2026-12-20";
+    version = "0.8.0";
     src = fetchFromGitHub {
       owner = "saecki";
       repo = "crates.nvim";
-      rev = "c5c50753e2b067b0a78eb96e6b3abccd960f7b8d";
-      hash = "sha256-Eb6/iSZR7aj7rtwebkESiyjPAVl4fRvEDQDxLcoQGBg=";
+      tag = "v0.8.0";
+      hash = "sha256-KLgIULDEVCeWLtUfJv6jxxhwyVgLky8/tQ5YXPOIRSg=";
     };
     meta.homepage = "https://github.com/saecki/crates.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";

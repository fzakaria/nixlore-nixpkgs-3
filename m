From: "Scott Milliken" <scott@deltaex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated neovim to release 0.1.0.
Date: Mon, 02 Nov 2015 02:30:48 +0000
Message-ID: <10787.patch.f2b68eb13641@nixpkgs.nixlore.dev>
In-Reply-To: <10787@nixpkgs.nixlore.dev>
References: <10787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10787/commits/f2b68eb13641068902c268459ae9a493bccee6e0
X-GitHub-Login: smilliken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 252a1e93c642..d70674ca415f 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -15,7 +15,7 @@ with stdenv.lib;
 
 let
 
-  version = "2015-10-12";
+  version = "0.1.0";
 
   # Note: this is NOT the libvterm already in nixpkgs, but some NIH silliness:
   neovimLibvterm = let version = "2015-02-23"; in stdenv.mkDerivation {
@@ -63,8 +63,8 @@ let
     name = "neovim-${version}";
 
     src = fetchFromGitHub {
-      sha256 = "1rlybdldz708pz7k0qs2rpm0cjk8ywwyj5s38hyq4mzsswqszdsc";
-      rev = "a3f048ee06dea15490d7b874d295c3fc850cdc51";
+      sha256 = "1704f3dqf5p6hicpzf0pi21n6ymylra9prsm4azvqp86allmvnfx";
+      rev = "c4826c300340a9e4df20964a14650caf64fc1b58";
       repo = "neovim";
       owner = "neovim";
     };

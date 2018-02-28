From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tried updating it but it failed
Date: Wed, 28 Feb 2018 06:49:49 +0000
Message-ID: <36109.patch.6ef317bb7ca3@nixpkgs.nixlore.dev>
In-Reply-To: <36109@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109/commits/6ef317bb7ca333c0e1a10b4ba49883cc0bf6bfb7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/neovim-gtk.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
index c61aaa459e07..20348ad4386d 100644
--- a/pkgs/applications/editors/neovim/neovim-gtk.nix
+++ b/pkgs/applications/editors/neovim/neovim-gtk.nix
@@ -17,8 +17,8 @@ buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "daa84";
     repo = "neovim-gtk";
-    rev = "30b7fc87e1e92ac2bb102fd6af6a960fc75017ac";
-    sha256 = "14yy611b6pgy3qay0g1nnwss66xckz0ljw7ixpsqbwi0imjvda27";
+    rev = "74d7417564012ff9a98df179470cedd5677b1018";
+    sha256 = "0x031vjm2a9kr1cn2gsfd33bp7y43n4yznprdqb4ligm22ddlwjz";
   };
 
   propagatedBuildInputs= [

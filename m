From: "BananchickPasha" <smidy999green@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] removed comments
Date: Sun, 01 Dec 2019 21:21:11 +0000
Message-ID: <74804.patch.bea366d88f6b@nixpkgs.nixlore.dev>
In-Reply-To: <74804@nixpkgs.nixlore.dev>
References: <74804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74804/commits/bea366d88f6b973f2cfd3d609dd0913aa1eabdc9
X-GitHub-Login: BananchickPasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/athame-zsh.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/shells/zsh/athame-zsh.nix b/pkgs/shells/zsh/athame-zsh.nix
index 81153162cc95..6e596e09184f 100644
--- a/pkgs/shells/zsh/athame-zsh.nix
+++ b/pkgs/shells/zsh/athame-zsh.nix
@@ -19,11 +19,9 @@ zsh.overrideAttrs(o: {
     cp ${athame}/athame_zsh.h ./Src/Zle/athame_intermediary.h
     cp -r ${vimbed} ./Src/Zle/vimbed
     '';
-  #patches = o.upstreamPatches;
   buildInputs = [vim ncurses zsh];
   makeFlags = [
     "ATHAME_VIM_BIN=${vimbin}"
-    #"SHLIB_LIBS=\"-lncurses -lutil\""
     "ATHAME_USE_JOBS_DEFAULT=1"
   ];
   postPatch = ''

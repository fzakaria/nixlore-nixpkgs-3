From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phonon-backend-vlc: use qt5 by default
Date: Tue, 26 Jun 2018 11:31:50 +0000
Message-ID: <42586.c400274833@nixpkgs.nixlore.dev>
In-Reply-To: <42586@nixpkgs.nixlore.dev>
References: <42586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42586#issuecomment-400274833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42586&attempt_id=ba9005c5-8d8e-4c17-bfff-73b95b1d503a)

Attempted: libsForQt5.phonon-backend-vlc, minitube

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zs9ggs31332gam82wzpzvbn3rbcbciz7-minitube-2.9
shrinking /nix/store/zs9ggs31332gam82wzpzvbn3rbcbciz7-minitube-2.9/bin/.minitube-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zs9ggs31332gam82wzpzvbn3rbcbciz7-minitube-2.9/bin
patching script interpreter paths in /nix/store/zs9ggs31332gam82wzpzvbn3rbcbciz7-minitube-2.9
checking for references to /build in /nix/store/zs9ggs31332gam82wzpzvbn3rbcbciz7-minitube-2.9...
postPatchMkspecs
postPatchMkspecs
/nix/store/2kas4yj93ff48yy4z1ix6pabhsvj8lf0-phonon-backend-vlc-qt5-0.10.1
/nix/store/zs9ggs31332gam82wzpzvbn3rbcbciz7-minitube-2.9
```

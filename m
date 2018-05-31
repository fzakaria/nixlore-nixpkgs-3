From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compton-git: 2016-08-10 -> 2018-05-21
Date: Thu, 31 May 2018 17:21:12 +0000
Message-ID: <41317.c393608091@nixpkgs.nixlore.dev>
In-Reply-To: <41317@nixpkgs.nixlore.dev>
References: <41317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41317#issuecomment-393608091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41317&attempt_id=06815ca5-5867-4d29-b063-684092178545)

Attempted: compton-git

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5nb32xvafbjva9cakfv7bh36glwkl8qy-compton-git-2018-05-21
shrinking /nix/store/5nb32xvafbjva9cakfv7bh36glwkl8qy-compton-git-2018-05-21/bin/compton
gzipping man pages under /nix/store/5nb32xvafbjva9cakfv7bh36glwkl8qy-compton-git-2018-05-21/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nb32xvafbjva9cakfv7bh36glwkl8qy-compton-git-2018-05-21/bin
patching script interpreter paths in /nix/store/5nb32xvafbjva9cakfv7bh36glwkl8qy-compton-git-2018-05-21
/nix/store/5nb32xvafbjva9cakfv7bh36glwkl8qy-compton-git-2018-05-21/bin/compton-trans: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5nb32xvafbjva9cakfv7bh36glwkl8qy-compton-git-2018-05-21...
/nix/store/5nb32xvafbjva9cakfv7bh36glwkl8qy-compton-git-2018-05-21
```

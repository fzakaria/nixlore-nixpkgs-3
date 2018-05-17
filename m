From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thepeg: 2.1.2 -> 2.1.3
Date: Thu, 17 May 2018 09:53:27 +0000
Message-ID: <40634.c389811815@nixpkgs.nixlore.dev>
In-Reply-To: <40634@nixpkgs.nixlore.dev>
References: <40634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40634#issuecomment-389811815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40634&attempt_id=11a713e9-f8de-49a3-90f4-2732438ad486)

Attempted: thepeg

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9bvvva6z06l6acw4y2s0fvh1xvqxvp7m-graphicsmagick-imagemagick-compat-1.3.29
gzipping man pages under /nix/store/9bvvva6z06l6acw4y2s0fvh1xvqxvp7m-graphicsmagick-imagemagick-compat-1.3.29/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bvvva6z06l6acw4y2s0fvh1xvqxvp7m-graphicsmagick-imagemagick-compat-1.3.29/bin
patching script interpreter paths in /nix/store/9bvvva6z06l6acw4y2s0fvh1xvqxvp7m-graphicsmagick-imagemagick-compat-1.3.29
checking for references to /build in /nix/store/9bvvva6z06l6acw4y2s0fvh1xvqxvp7m-graphicsmagick-imagemagick-compat-1.3.29...
cannot build derivation '/nix/store/x85wmg620gm8c581ybiv3vvd09lnky3q-rivet-2.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n9z0p8qa7qasmah7gbif2jp78f6qk49d-thepeg-2.1.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/n9z0p8qa7qasmah7gbif2jp78f6qk49d-thepeg-2.1.3.drv' failed
```

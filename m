From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim: fix gperf error on dev-version
Date: Sat, 12 May 2018 21:24:26 +0000
Message-ID: <40400.c388584005@nixpkgs.nixlore.dev>
In-Reply-To: <40400@nixpkgs.nixlore.dev>
References: <40400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40400#issuecomment-388584005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40400&attempt_id=7197c213-33e8-4ed1-b25e-59c701ea3d94)

Attempted: neovim

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/av6w1v2yd8yx24sxdpf355d2c3dmjd6i-neovim-unwrapped-0.2.2
shrinking /nix/store/av6w1v2yd8yx24sxdpf355d2c3dmjd6i-neovim-unwrapped-0.2.2/bin/nvim
gzipping man pages under /nix/store/av6w1v2yd8yx24sxdpf355d2c3dmjd6i-neovim-unwrapped-0.2.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/av6w1v2yd8yx24sxdpf355d2c3dmjd6i-neovim-unwrapped-0.2.2/bin
patching script interpreter paths in /nix/store/av6w1v2yd8yx24sxdpf355d2c3dmjd6i-neovim-unwrapped-0.2.2
/nix/store/av6w1v2yd8yx24sxdpf355d2c3dmjd6i-neovim-unwrapped-0.2.2/share/nvim/runtime/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/av6w1v2yd8yx24sxdpf355d2c3dmjd6i-neovim-unwrapped-0.2.2...
building '/nix/store/wg0187ymbgmaq1akmqlyz3chdhcinzya-neovim.drv'...
```

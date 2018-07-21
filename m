From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qvim, vim_configurable: get rid of composableDerivation
Date: Sat, 21 Jul 2018 13:32:33 +0000
Message-ID: <43886.c406796993@nixpkgs.nixlore.dev>
In-Reply-To: <43886@nixpkgs.nixlore.dev>
References: <43886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43886#issuecomment-406796993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43886&attempt_id=46080f99-9674-4ef8-993e-1f925cf9ae57)

Attempted: vimNox, ezquake, vim_configurable, vimHugeX, vimPlugins.pluginnames2nix

Partial log (click to expand)
```
./cd_linux.c
./com_msg.c
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/svfamhrk6kqralsdi8jnr4a2plsffyfp-ezquake-3.0.1
shrinking /nix/store/svfamhrk6kqralsdi8jnr4a2plsffyfp-ezquake-3.0.1/bin/ezquake
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/svfamhrk6kqralsdi8jnr4a2plsffyfp-ezquake-3.0.1/bin
patching script interpreter paths in /nix/store/svfamhrk6kqralsdi8jnr4a2plsffyfp-ezquake-3.0.1
checking for references to /build in /nix/store/svfamhrk6kqralsdi8jnr4a2plsffyfp-ezquake-3.0.1...
building '/nix/store/g8m68w30jix2bakanx95qgg8d5iq914n-vim-plugin-names-to-nix.drv'...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 05 Aug 2018 09:53:24 +0000
Message-ID: <43282.c410508578@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-410508578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43282&attempt_id=31564918-e294-407b-b75c-200116c5182f)

Attempted: lambda-mod-zsh-theme, nix-zsh-completions

Partial log (click to expand)
```
installing
patching script interpreter paths in .
./lambda-mod.zsh-theme: interpreter directive changed from "/usr/bin/env zsh" to "/nix/store/86bybqzriqfihqic4bxghrj8ww2ljk1d-zsh-5.5.1/bin/zsh"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/if5vldckglf5rvdl9b7pf2daiacjsikf-lambda-mod-zsh-theme-unstable-2017-10-08
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/if5vldckglf5rvdl9b7pf2daiacjsikf-lambda-mod-zsh-theme-unstable-2017-10-08
checking for references to /build in /nix/store/if5vldckglf5rvdl9b7pf2daiacjsikf-lambda-mod-zsh-theme-unstable-2017-10-08...
/nix/store/if5vldckglf5rvdl9b7pf2daiacjsikf-lambda-mod-zsh-theme-unstable-2017-10-08
/nix/store/nsq86kxmbgr5wwg6qfxv074py8l3y220-nix-zsh-completions-0.4.0
```

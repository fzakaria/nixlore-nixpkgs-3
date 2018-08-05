From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 05 Aug 2018 15:23:12 +0000
Message-ID: <43282.c410527343@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-410527343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43282&attempt_id=4d3885c9-9fed-4d4c-bf4d-285690983929)

Attempted: lambda-mod-zsh-theme, nix-zsh-completions

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c64wyvxa22pynl3mzp6waq28ndjm8wzx-lambda-mod-zsh-theme-unstable-2017-10-08
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g5s02zis189wm8c1iyv8vgw8kj3lqlfk-nix-zsh-completions-0.4.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c64wyvxa22pynl3mzp6waq28ndjm8wzx-lambda-mod-zsh-theme-unstable-2017-10-08
checking for references to /build in /nix/store/g5s02zis189wm8c1iyv8vgw8kj3lqlfk-nix-zsh-completions-0.4.0...
checking for references to /build in /nix/store/c64wyvxa22pynl3mzp6waq28ndjm8wzx-lambda-mod-zsh-theme-unstable-2017-10-08...
/nix/store/c64wyvxa22pynl3mzp6waq28ndjm8wzx-lambda-mod-zsh-theme-unstable-2017-10-08
/nix/store/g5s02zis189wm8c1iyv8vgw8kj3lqlfk-nix-zsh-completions-0.4.0
```

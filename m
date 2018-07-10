From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Tue, 10 Jul 2018 14:25:04 +0000
Message-ID: <43282.c403841569@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-403841569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43282&attempt_id=35fb99fe-d281-43d1-8bc5-bdd87968d788)

Attempted: lambda-mod-zsh-theme, nix-zsh-completions

Partial log (click to expand)
```
installing
patching script interpreter paths in .
./lambda-mod.zsh-theme: interpreter directive changed from "/usr/bin/env zsh" to "/nix/store/7i5ym1srqq454abdc0k1ahs4vpn4j708-zsh-5.5.1/bin/zsh"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/px9fz6lsqs5v9q3kmrmr1ckgmawxkdsm-lambda-mod-zsh-theme-unstable-2017-10-08
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/px9fz6lsqs5v9q3kmrmr1ckgmawxkdsm-lambda-mod-zsh-theme-unstable-2017-10-08
checking for references to /build in /nix/store/px9fz6lsqs5v9q3kmrmr1ckgmawxkdsm-lambda-mod-zsh-theme-unstable-2017-10-08...
/nix/store/px9fz6lsqs5v9q3kmrmr1ckgmawxkdsm-lambda-mod-zsh-theme-unstable-2017-10-08
/nix/store/blrbh6scgmchsafg6gv8mmaabnj8k56f-nix-zsh-completions-0.4.0
```

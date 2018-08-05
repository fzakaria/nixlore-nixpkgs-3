From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 05 Aug 2018 09:53:05 +0000
Message-ID: <43282.c410508567@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-410508567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43282&attempt_id=c6f027c0-9d33-4f76-9ad7-ca74ed322c64)

Attempted: lambda-mod-zsh-theme, nix-zsh-completions

Partial log (click to expand)
```
installing
patching script interpreter paths in .
./lambda-mod.zsh-theme: interpreter directive changed from "/usr/bin/env zsh" to "/nix/store/9lfz6xj30b45xmyingcix77f3s1gp3ay-zsh-5.5.1/bin/zsh"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i9l5m6g8914hh3jlamzqglyizx5dmh99-lambda-mod-zsh-theme-unstable-2017-10-08
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i9l5m6g8914hh3jlamzqglyizx5dmh99-lambda-mod-zsh-theme-unstable-2017-10-08
checking for references to /build in /nix/store/i9l5m6g8914hh3jlamzqglyizx5dmh99-lambda-mod-zsh-theme-unstable-2017-10-08...
/nix/store/i9l5m6g8914hh3jlamzqglyizx5dmh99-lambda-mod-zsh-theme-unstable-2017-10-08
/nix/store/1jn5b5zysxxg8yx1b45605mq6r1gnsic-nix-zsh-completions-0.4.0
```

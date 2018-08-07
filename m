From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Tue, 07 Aug 2018 13:59:31 +0000
Message-ID: <43282.c411066120@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-411066120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43282&attempt_id=75256463-f463-42bf-83b4-e9e02ecaa86c)

Attempted: lambda-mod-zsh-theme, nix-zsh-completions

Partial log (click to expand)
```
installing
patching script interpreter paths in .
./lambda-mod.zsh-theme: interpreter directive changed from "/usr/bin/env zsh" to "/nix/store/9lfz6xj30b45xmyingcix77f3s1gp3ay-zsh-5.5.1/bin/zsh"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/igq8lbcfcxmmkcsrcv39wr39n7wrr1pm-lambda-mod-zsh-theme-unstable-2017-10-08
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/igq8lbcfcxmmkcsrcv39wr39n7wrr1pm-lambda-mod-zsh-theme-unstable-2017-10-08
checking for references to /build in /nix/store/igq8lbcfcxmmkcsrcv39wr39n7wrr1pm-lambda-mod-zsh-theme-unstable-2017-10-08...
/nix/store/igq8lbcfcxmmkcsrcv39wr39n7wrr1pm-lambda-mod-zsh-theme-unstable-2017-10-08
/nix/store/l2fbkaa0cgmfs4qx80hvllrlw29fy4mi-nix-zsh-completions-0.4.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.17.2 -> 0.17.3
Date: Sun, 25 Nov 2018 19:32:48 +0000
Message-ID: <51035.c441465949@nixpkgs.nixlore.dev>
In-Reply-To: <51035@nixpkgs.nixlore.dev>
References: <51035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51035#issuecomment-441465949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51035&attempt_id=c1294d07-0575-47ce-8339-d569064d7aec)

Attempted: terragrunt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hh686lxmb1bkir0zlwdg3aixwihwwx3b-terragrunt-0.17.3-bin
shrinking /nix/store/hh686lxmb1bkir0zlwdg3aixwihwwx3b-terragrunt-0.17.3-bin/bin/.terragrunt-wrapped
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hh686lxmb1bkir0zlwdg3aixwihwwx3b-terragrunt-0.17.3-bin/bin
patching script interpreter paths in /nix/store/hh686lxmb1bkir0zlwdg3aixwihwwx3b-terragrunt-0.17.3-bin
checking for references to /build in /nix/store/hh686lxmb1bkir0zlwdg3aixwihwwx3b-terragrunt-0.17.3-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/hh686lxmb1bkir0zlwdg3aixwihwwx3b-terragrunt-0.17.3-bin
```

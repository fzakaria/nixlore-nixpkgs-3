From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.5.1 -> 5.6
Date: Tue, 04 Sep 2018 18:35:48 +0000
Message-ID: <46052.c418473369@nixpkgs.nixlore.dev>
In-Reply-To: <46052@nixpkgs.nixlore.dev>
References: <46052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46052#issuecomment-418473369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46052&attempt_id=df58c8f0-556c-47ad-bed0-edfdffffd21b)

Attempted: zsh

Partial log (click to expand)
```
mkdir -m 755 -p -- /nix/store/fkwzhvvwiw8ajmgh9ws0b1vsw0s9pfxd-zsh-5.6/share/zsh/5.6/help
install: cannot stat './help/*': No such file or directory
make[1]: Leaving directory '/private/tmp/nix-build-zsh-5.6.drv-0/zsh-5.6/Doc'
post-installation fixup
gzipping man pages under /nix/store/fkwzhvvwiw8ajmgh9ws0b1vsw0s9pfxd-zsh-5.6/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkwzhvvwiw8ajmgh9ws0b1vsw0s9pfxd-zsh-5.6/lib  /nix/store/fkwzhvvwiw8ajmgh9ws0b1vsw0s9pfxd-zsh-5.6/bin
patching script interpreter paths in /nix/store/fkwzhvvwiw8ajmgh9ws0b1vsw0s9pfxd-zsh-5.6
/nix/store/fkwzhvvwiw8ajmgh9ws0b1vsw0s9pfxd-zsh-5.6/share/zsh/5.6/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/fkwzhvvwiw8ajmgh9ws0b1vsw0s9pfxd-zsh-5.6
```

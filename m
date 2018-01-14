From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.29 -> 0.31
Date: Sun, 14 Jan 2018 22:21:00 +0000
Message-ID: <33869.r88696446@nixpkgs.nixlore.dev>
In-Reply-To: <33869@nixpkgs.nixlore.dev>
References: <33869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33869#pullrequestreview-88696446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/05jm8rdxg9hq6n529d8jw7bd1q4wdc5s-spectre-meltdown-checker-0.31
strip is /nix/store/wxn5gn8amxm1w0ikcx4gbs8a17wvss4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/05jm8rdxg9hq6n529d8jw7bd1q4wdc5s-spectre-meltdown-checker-0.31/lib  /nix/store/05jm8rdxg9hq6n529d8jw7bd1q4wdc5s-spectre-meltdown-checker-0.31/bin 
patching script interpreter paths in /nix/store/05jm8rdxg9hq6n529d8jw7bd1q4wdc5s-spectre-meltdown-checker-0.31
/nix/store/05jm8rdxg9hq6n529d8jw7bd1q4wdc5s-spectre-meltdown-checker-0.31/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-spectre-meltdown-checker-0.31.drv-0 in /nix/store/05jm8rdxg9hq6n529d8jw7bd1q4wdc5s-spectre-meltdown-checker-0.31...
/nix/store/05jm8rdxg9hq6n529d8jw7bd1q4wdc5s-spectre-meltdown-checker-0.31
```

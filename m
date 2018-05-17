From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ftp: 1.4.0 -> 1.5.1
Date: Thu, 17 May 2018 14:29:41 +0000
Message-ID: <40673.c389886785@nixpkgs.nixlore.dev>
In-Reply-To: <40673@nixpkgs.nixlore.dev>
References: <40673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40673#issuecomment-389886785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40673&attempt_id=2ee35c66-09a0-4d39-a247-e91cc30aed1d)

Attempted: git-ftp

Partial log (click to expand)
```
        -o  git-ftp.1
make[1]: Leaving directory '/private/tmp/nix-build-git-ftp-1.5.1.drv-0/source/man'
post-installation fixup
moving /nix/store/8h6b7xrgln52mh92g86q5gl19sjx7bqx-git-ftp-1.5.1/man to /nix/store/8h6b7xrgln52mh92g86q5gl19sjx7bqx-git-ftp-1.5.1/share/man
gzipping man pages under /nix/store/8h6b7xrgln52mh92g86q5gl19sjx7bqx-git-ftp-1.5.1/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8h6b7xrgln52mh92g86q5gl19sjx7bqx-git-ftp-1.5.1/bin
patching script interpreter paths in /nix/store/8h6b7xrgln52mh92g86q5gl19sjx7bqx-git-ftp-1.5.1
/nix/store/8h6b7xrgln52mh92g86q5gl19sjx7bqx-git-ftp-1.5.1/bin/git-ftp: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/8h6b7xrgln52mh92g86q5gl19sjx7bqx-git-ftp-1.5.1
```

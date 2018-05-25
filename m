From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.6.11 -> 1.7.1
Date: Fri, 25 May 2018 13:01:58 +0000
Message-ID: <41078.c392050853@nixpkgs.nixlore.dev>
In-Reply-To: <41078@nixpkgs.nixlore.dev>
References: <41078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41078#issuecomment-392050853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41078&attempt_id=95519e08-923b-4955-a947-e5bd87669b93)

Attempted: gopass

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9439b34lm3m0ff3s78gzv7cwj7dq5ra1-gopass-1.7.1-bin/bin
patching script interpreter paths in /nix/store/9439b34lm3m0ff3s78gzv7cwj7dq5ra1-gopass-1.7.1-bin
checking for references to /build in /nix/store/9439b34lm3m0ff3s78gzv7cwj7dq5ra1-gopass-1.7.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/m7rxzzdgnd194q76xdrawkc6wp33fwjk-gopass-1.7.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m7rxzzdgnd194q76xdrawkc6wp33fwjk-gopass-1.7.1
/nix/store/m7rxzzdgnd194q76xdrawkc6wp33fwjk-gopass-1.7.1/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/m7rxzzdgnd194q76xdrawkc6wp33fwjk-gopass-1.7.1/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/m7rxzzdgnd194q76xdrawkc6wp33fwjk-gopass-1.7.1...
/nix/store/9439b34lm3m0ff3s78gzv7cwj7dq5ra1-gopass-1.7.1-bin
```

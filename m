From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: override GOPASS_CONFIG to fix completion generation
Date: Fri, 22 Jun 2018 22:56:01 +0000
Message-ID: <42400.c399604777@nixpkgs.nixlore.dev>
In-Reply-To: <42400@nixpkgs.nixlore.dev>
References: <42400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42400#issuecomment-399604777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42400&attempt_id=8d707af5-2fa4-4f69-ae2f-8578ef0f075b)

Attempted: gopass

Partial log (click to expand)
```
/private/tmp/nix-build-gopass-1.8.1.drv-0
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y1xl28fhw9i1zrszrzhi4l6iwnz6pr7b-gopass-1.8.1-bin/bin
patching script interpreter paths in /nix/store/y1xl28fhw9i1zrszrzhi4l6iwnz6pr7b-gopass-1.8.1-bin
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/cl52zz6vy1csffzfy5cmzndwmqccnphr-gopass-1.8.1
/nix/store/cl52zz6vy1csffzfy5cmzndwmqccnphr-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/cl52zz6vy1csffzfy5cmzndwmqccnphr-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/y1xl28fhw9i1zrszrzhi4l6iwnz6pr7b-gopass-1.8.1-bin
```

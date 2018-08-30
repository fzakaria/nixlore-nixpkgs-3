From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.3.0 -> 1.4.2
Date: Thu, 30 Aug 2018 19:19:40 +0000
Message-ID: <45803.c417436416@nixpkgs.nixlore.dev>
In-Reply-To: <45803@nixpkgs.nixlore.dev>
References: <45803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45803#issuecomment-417436416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45803&attempt_id=c60987f4-8f20-4a54-af51-7acc8e6c6312)

Attempted: pspg

Partial log (click to expand)
```
install flags: SHELL=/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash PREFIX=/nix/store/ic3zgkn6gc25wbhx5f5g50qv828l69z5-pspg-1.4.2 PKG_CONFIG=/nix/store/58cqd02bw9n2mwbp0zbyki8vsb5vm1r1-pkg-config-0.29.2/bin/pkg-config install
tools/install.sh bin pspg "/nix/store/ic3zgkn6gc25wbhx5f5g50qv828l69z5-pspg-1.4.2/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ic3zgkn6gc25wbhx5f5g50qv828l69z5-pspg-1.4.2
shrinking /nix/store/ic3zgkn6gc25wbhx5f5g50qv828l69z5-pspg-1.4.2/bin/pspg
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ic3zgkn6gc25wbhx5f5g50qv828l69z5-pspg-1.4.2/bin
patching script interpreter paths in /nix/store/ic3zgkn6gc25wbhx5f5g50qv828l69z5-pspg-1.4.2
checking for references to /build in /nix/store/ic3zgkn6gc25wbhx5f5g50qv828l69z5-pspg-1.4.2...
/nix/store/ic3zgkn6gc25wbhx5f5g50qv828l69z5-pspg-1.4.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2.0.11 -> 2.0.13
Date: Mon, 19 Mar 2018 23:29:10 +0000
Message-ID: <37387.c374420579@nixpkgs.nixlore.dev>
In-Reply-To: <37387@nixpkgs.nixlore.dev>
References: <37387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37387#issuecomment-374420579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37387&attempt_id=98a28ac0-958c-4714-88e4-1839bcc8c27a)

Attempted: browserpass

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ricqj80biixrd2fv0799wfmkmmhqz3zz-browserpass-2.0.13-bin/lib  /nix/store/ricqj80biixrd2fv0799wfmkmmhqz3zz-browserpass-2.0.13-bin/bin
patching script interpreter paths in /nix/store/ricqj80biixrd2fv0799wfmkmmhqz3zz-browserpass-2.0.13-bin
checking for references to /build in /nix/store/ricqj80biixrd2fv0799wfmkmmhqz3zz-browserpass-2.0.13-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/w7ridxic750jbv9jcv427n3fk6bdp27g-browserpass-2.0.13
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/w7ridxic750jbv9jcv427n3fk6bdp27g-browserpass-2.0.13
/nix/store/w7ridxic750jbv9jcv427n3fk6bdp27g-browserpass-2.0.13/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/w7ridxic750jbv9jcv427n3fk6bdp27g-browserpass-2.0.13...
/nix/store/ricqj80biixrd2fv0799wfmkmmhqz3zz-browserpass-2.0.13-bin
```

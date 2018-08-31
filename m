From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: 1.28 -> 1.32
Date: Fri, 31 Aug 2018 08:19:41 +0000
Message-ID: <45850.c417590500@nixpkgs.nixlore.dev>
In-Reply-To: <45850@nixpkgs.nixlore.dev>
References: <45850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45850#issuecomment-417590500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45850&attempt_id=91b53e9a-4830-4092-b3e1-0c8af0fcdc87)

Attempted: libgpgerror

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/z6zrhkjm10gyjdj3v5m0sgmk5pr403f5-libgpg-error-1.32-dev/bin
patching script interpreter paths in /nix/store/z6zrhkjm10gyjdj3v5m0sgmk5pr403f5-libgpg-error-1.32-dev
/nix/store/z6zrhkjm10gyjdj3v5m0sgmk5pr403f5-libgpg-error-1.32-dev/bin/gpgrt-config: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/z6zrhkjm10gyjdj3v5m0sgmk5pr403f5-libgpg-error-1.32-dev/bin/gpg-error-config: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/z6zrhkjm10gyjdj3v5m0sgmk5pr403f5-libgpg-error-1.32-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/pvpg28xxa024pq59v9w6942n4kimwqnq-libgpg-error-1.32-info
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pvpg28xxa024pq59v9w6942n4kimwqnq-libgpg-error-1.32-info
checking for references to /build in /nix/store/pvpg28xxa024pq59v9w6942n4kimwqnq-libgpg-error-1.32-info...
/nix/store/hj3k7nlpw8vmkh7785qdk8ql0qq7i1r1-libgpg-error-1.32
```

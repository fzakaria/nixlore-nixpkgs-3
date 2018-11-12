From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 3.1 -> 3.2
Date: Mon, 12 Nov 2018 09:45:09 +0000
Message-ID: <50261.c437817457@nixpkgs.nixlore.dev>
In-Reply-To: <50261@nixpkgs.nixlore.dev>
References: <50261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50261#issuecomment-437817457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50261&attempt_id=788a692f-0afc-441c-983c-ecce1aaf41a8)

Attempted: nano

Partial log (click to expand)
```
shrinking /nix/store/82vd81kdk83qb8hpzk4a7p2skjwg099s-nano-3.2/bin/nano
gzipping man pages under /nix/store/82vd81kdk83qb8hpzk4a7p2skjwg099s-nano-3.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/82vd81kdk83qb8hpzk4a7p2skjwg099s-nano-3.2/bin
patching script interpreter paths in /nix/store/82vd81kdk83qb8hpzk4a7p2skjwg099s-nano-3.2
checking for references to /build in /nix/store/82vd81kdk83qb8hpzk4a7p2skjwg099s-nano-3.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/s7il497930yl5f43xla7wwcxlzv843yq-nano-3.2-info
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s7il497930yl5f43xla7wwcxlzv843yq-nano-3.2-info
checking for references to /build in /nix/store/s7il497930yl5f43xla7wwcxlzv843yq-nano-3.2-info...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libestr: 0.1.10 -> 0.1.11
Date: Fri, 09 Nov 2018 22:01:54 +0000
Message-ID: <50074.c437508742@nixpkgs.nixlore.dev>
In-Reply-To: <50074@nixpkgs.nixlore.dev>
References: <50074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50074#issuecomment-437508742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50074&attempt_id=3a90074d-fe8d-4152-a0cd-655609fa6ce9)

Attempted: libestr

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libestr-0.1.11'
make[1]: Leaving directory '/build/libestr-0.1.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6x3by9mhf2asjy7jipa0dnmz7jgjdal8-libestr-0.1.11
shrinking /nix/store/6x3by9mhf2asjy7jipa0dnmz7jgjdal8-libestr-0.1.11/lib/libestr.so.0.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6x3by9mhf2asjy7jipa0dnmz7jgjdal8-libestr-0.1.11/lib
patching script interpreter paths in /nix/store/6x3by9mhf2asjy7jipa0dnmz7jgjdal8-libestr-0.1.11
checking for references to /build in /nix/store/6x3by9mhf2asjy7jipa0dnmz7jgjdal8-libestr-0.1.11...
/nix/store/6x3by9mhf2asjy7jipa0dnmz7jgjdal8-libestr-0.1.11
```

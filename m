From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at: run tests
Date: Fri, 16 Nov 2018 16:32:22 +0000
Message-ID: <50461.c439449425@nixpkgs.nixlore.dev>
In-Reply-To: <50461@nixpkgs.nixlore.dev>
References: <50461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50461#issuecomment-439449425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50461&attempt_id=6de55045-1360-4693-b9b3-00c685ce39ae)

Attempted: at

Partial log (click to expand)
```
shrinking /nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23/bin/at
gzipping man pages under /nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23/bin  /nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23/sbin
patching script interpreter paths in /nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23
/nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23/sbin/atrun: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23/bin/batch: interpreter directive changed from " /bin/sh -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23...
moving /nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23/sbin/* to /nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23/bin
/nix/store/p8pfj7hvkk2w8gw7hqj8187w9i1mjv8h-at-3.1.23
```
